#include <stdio.h>
#include "xparameters.h"
#include "netif/xadapter.h"
#include "platform.h"
#include "platform_config.h"
#include "lwip/tcp.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xaxivdma.h"
#include "xvtc.h"
#include "sleep.h"

void tcp_fasttmr(void);
void tcp_slowtmr(void);

// ===== 视频与内存配置 =====
#define ACTIVE_WIDTH        256
#define ACTIVE_HEIGHT       256
#define BYTES_PER_PIXEL     2
#define STRIDE              (ACTIVE_WIDTH * BYTES_PER_PIXEL)
#define FRAME_SIZE          (STRIDE * ACTIVE_HEIGHT)

#define IMAGE_POOL_BASE     (UINTPTR)0x800000000ULL
#define MAX_IMAGES          1000
#define BLACK_FRAME_ADDR    (IMAGE_POOL_BASE + MAX_IMAGES * FRAME_SIZE)

#define VDMA_DEVICE_ID      XPAR_AXIVDMA_0_DEVICE_ID
#define VTC_DEVICE_ID       XPAR_VTC_0_DEVICE_ID

// ===== 全局控制标志 (给网络回调函数使用) =====
volatile int play_state = 1;          // 1: 播放, 0: 停止(黑屏)
volatile u32 current_display_idx = 0; // 当前显示的图片索引 (0 ~ MAX_IMAGES-1)
XAxiVdma AxiVdma;
XVtc Vtc;

// lwIP 相关的外部声明
extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;
static struct netif server_netif;
struct netif *echo_netif;
void lwip_init();
int start_video_server(); // 我们自定义的网络服务启动函数

// 生成一张纯黑的图，用于 STOP 状态
static void GenerateBlackFrame() {
    memset((void*)BLACK_FRAME_ADDR, 0, FRAME_SIZE);
    Xil_DCacheFlushRange(BLACK_FRAME_ADDR, FRAME_SIZE);
}

// 初始化视频管线
int InitVideoPipeline() {
    XAxiVdma_Config *VdmaConfig;
    XVtc_Config *VtcConfig;
    XAxiVdma_DmaSetup ReadCfg;

    GenerateBlackFrame(); // 准备好停播时的黑屏

    VdmaConfig = XAxiVdma_LookupConfig(VDMA_DEVICE_ID);
    XAxiVdma_CfgInitialize(&AxiVdma, VdmaConfig, VdmaConfig->BaseAddress);
    XAxiVdma_Reset(&AxiVdma, XAXIVDMA_READ);
    while (XAxiVdma_ResetNotDone(&AxiVdma, XAXIVDMA_READ));

    // 配置 VDMA
    memset(&ReadCfg, 0, sizeof(XAxiVdma_DmaSetup));
    ReadCfg.VertSizeInput      = ACTIVE_HEIGHT;
    ReadCfg.HoriSizeInput      = STRIDE;
    ReadCfg.Stride             = STRIDE;
    ReadCfg.EnableCircularBuf  = 1; // 保持循环发送
    ReadCfg.EnableSync         = 0;
    XAxiVdma_DmaConfig(&AxiVdma, XAXIVDMA_READ, &ReadCfg);

    // 初始地址设为第 0 张图
    UINTPTR initial_addr = IMAGE_POOL_BASE;
    for (int i = 0; i < 3; i++) ReadCfg.FrameStoreStartAddr[i] = initial_addr;
    XAxiVdma_DmaSetBufferAddr(&AxiVdma, XAXIVDMA_READ, ReadCfg.FrameStoreStartAddr);
    XAxiVdma_DmaStart(&AxiVdma, XAXIVDMA_READ);

    // =================================================================
        // 配置并强制启动 VTC (★ 优化版：精确 400Hz，极限扩大垂直消隐区 ★)
        // 像素时钟 64MHz. 计算公式: 64,000,000 / (320 * 500) = 400.00 Hz
        // =================================================================
        VtcConfig = XVtc_LookupConfig(VTC_DEVICE_ID);
        XVtc_CfgInitialize(&Vtc, VtcConfig, VtcConfig->BaseAddress);
        XVtc_Timing vtcTiming = {0};

        vtcTiming.HActiveVideo  = ACTIVE_WIDTH;  // 256
        vtcTiming.VActiveVideo  = ACTIVE_HEIGHT; // 256

        // 👇 【水平时序】压缩行间隙，HTotal = 256 + 14 + 20 + 30 = 320
        vtcTiming.HFrontPorch   = 14;
        vtcTiming.HSyncWidth    = 20;
        vtcTiming.HBackPorch    = 30;
        vtcTiming.HSyncPolarity = 0;

        // 👇 【垂直时序】极限拉长帧间隙，VTotal = 256 + 44 + 50 + 150 = 500
        // 产生长达 244 行的垂直消隐区，给 UDP 发包留出连续的 1.22ms 真空期
        vtcTiming.V0FrontPorch  = 44;
        vtcTiming.V0SyncWidth   = 50;
        vtcTiming.V0BackPorch   = 150;
        vtcTiming.VSyncPolarity = 1;

        XVtc_SetGeneratorTiming(&Vtc, &vtcTiming);
        XVtc_Enable(&Vtc);
    u32 ctrl_val = XVtc_ReadReg(VtcConfig->BaseAddress, 0x00);
    XVtc_WriteReg(VtcConfig->BaseAddress, 0x00, ctrl_val | 0x22);

    return 0;
}

int main() {
    ip_addr_t ipaddr, netmask, gw;
    unsigned char mac_ethernet_address[] = { 0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };
    echo_netif = &server_netif;

    init_platform();

    // 静态 IP 配置 (建议固定 IP，方便 Python 脚本直连)
    IP4_ADDR(&ipaddr,  192, 168,   1,  10);
    IP4_ADDR(&netmask, 255, 255, 255,  0);
    IP4_ADDR(&gw,      192, 168,   1,  1);

    lwip_init();
    if (!xemac_add(echo_netif, &ipaddr, &netmask, &gw, mac_ethernet_address, PLATFORM_EMAC_BASEADDR)) {
        return -1;
    }
    netif_set_default(echo_netif);
    platform_enable_interrupts();
    netif_set_up(echo_netif);

    xil_printf("IP configured: 192.168.1.10\r\n");

    // 初始化硬件管线 (现已精确锁定 60 FPS 模式)
    InitVideoPipeline();
    xil_printf("Video Pipeline Initialized (240Hz Physical -> 60FPS UDP).\r\n");

    // 启动我们的双端口网络服务
    start_video_server();

    int last_play_state = -1;
    u32 last_display_idx = 0xFFFFFFFF;

    // ===== 核心主循环 =====
    while (1) {
        // 1. 处理网络定时器和收发
        if (TcpFastTmrFlag) { tcp_fasttmr(); TcpFastTmrFlag = 0; }
        if (TcpSlowTmrFlag) { tcp_slowtmr(); TcpSlowTmrFlag = 0; }
        xemacif_input(echo_netif);

        // 2. 动态调度 VDMA (真正的无缝热切换，告别撕裂！)
        if (play_state != last_play_state || (play_state == 1 && current_display_idx != last_display_idx)) {

            // 决定目标物理地址 (播放时指向图片，停止时指向纯黑区)
            UINTPTR target_addr = (play_state == 1) ? (IMAGE_POOL_BASE + current_display_idx * FRAME_SIZE) : BLACK_FRAME_ADDR;

            // 暴力写入硬件影子寄存器
            for(int i = 0; i < 3; i++) {
                u32 lsb_offset = 0x5C + (i * 8);
                u32 msb_offset = 0x60 + (i * 8);

                // 写入目标地址的低 32 位和高 32 位
                Xil_Out32(AxiVdma.BaseAddr + lsb_offset, (u32)(target_addr & 0xFFFFFFFF));
                Xil_Out32(AxiVdma.BaseAddr + msb_offset, (u32)(target_addr >> 32));
            }

            // 👇 【真·终极魔法补丁】：敲下 VDMA 的 "Enter" 键！
            // 读取当前的 VSIZE (偏移量 0x50) 并重新写回。
            // 这一瞬间，VDMA 会立刻将上面的新地址吃进去，并在下一帧无缝出图！
            u32 vsize_val = Xil_In32(AxiVdma.BaseAddr + 0x50);
            Xil_Out32(AxiVdma.BaseAddr + 0x50, vsize_val);
            // 👆 =========================================================

            last_play_state = play_state;
            last_display_idx = current_display_idx;
        }
    }

    cleanup_platform();
    return 0;
}
