#include <stdio.h>
#include <string.h>
#include "lwip/err.h"
#include "lwip/tcp.h"
#include "xil_printf.h"
#include "xil_cache.h"

#define FRAME_SIZE          (256 * 256 * 2)
#define IMAGE_POOL_BASE     (UINTPTR)0x800000000ULL

// 引用 main.c 中的全局变量
extern volatile int play_state;
extern volatile u32 current_display_idx;

// ==========================================
// 采用绝对偏移量，无视 TCP 分包碎片化
// ==========================================
static u32 total_bytes_written = 0;
static u32 last_flushed_img_idx = 0;

err_t data_recv_callback(void *arg, struct tcp_pcb *tpcb, struct pbuf *p, err_t err) {
    if (!p) {
        tcp_close(tpcb);
        tcp_recv(tpcb, NULL);
        // 【关键】客户端断开连接时，指针归零。方便下次重新传一批新图
        total_bytes_written = 0;
        last_flushed_img_idx = 0;
        xil_printf("Data Connection Closed. Resetting DDR Pointers.\r\n");
        return ERR_OK;
    }
    tcp_recved(tpcb, p->len);

    // 1. 绝对连续写入，完美拼接每一滴 "TCP 数据水流"
    UINTPTR dest_addr = IMAGE_POOL_BASE + total_bytes_written;
    memcpy((void*)dest_addr, p->payload, p->len);
    total_bytes_written += p->len;

    // 2. 检查是否有一张(甚至多张)完整图片已经拼装完毕
    u32 current_full_imgs = total_bytes_written / FRAME_SIZE;

    while (last_flushed_img_idx < current_full_imgs) {
        // 将刚拼装完的图片刷入物理 DDR，确保 VDMA 硬件立即可见
        UINTPTR flush_addr = IMAGE_POOL_BASE + (last_flushed_img_idx * FRAME_SIZE);
        Xil_DCacheFlushRange(flush_addr, FRAME_SIZE);

        xil_printf("-> Image %d Received & Cached.\r\n", last_flushed_img_idx);
        last_flushed_img_idx++;
    }

    pbuf_free(p);
    return ERR_OK;
}

err_t data_accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err) {
    tcp_recv(newpcb, data_recv_callback);
    return ERR_OK;
}

// ==========================================
// 端口 8081：指令接收回调 (极速解析)
// ==========================================
err_t cmd_recv_callback(void *arg, struct tcp_pcb *tpcb, struct pbuf *p, err_t err) {
    if (!p) {
        tcp_close(tpcb);
        tcp_recv(tpcb, NULL);
        return ERR_OK;
    }
    tcp_recved(tpcb, p->len);

    char cmd[64] = {0};
    u16 len = p->len < 63 ? p->len : 63;
    memcpy(cmd, p->payload, len);

    // 解析指令
    if (strncmp(cmd, "STOP", 4) == 0) {
        play_state = 0;
        xil_printf("CMD Exec: STOPPED\r\n");
    }
    else if (strncmp(cmd, "PLAY:", 5) == 0) {
        int idx = 0;
        if (sscanf(cmd, "PLAY:%d", &idx) == 1) {
            current_display_idx = idx;
            play_state = 1;
            xil_printf("CMD Exec: PLAYING Image %d\r\n", idx);
        }
    }

    pbuf_free(p);
    return ERR_OK;
}

err_t cmd_accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err) {
    tcp_recv(newpcb, cmd_recv_callback);
    return ERR_OK;
}

// ==========================================
// 启动双端口服务器
// ==========================================
int start_video_server() {
    struct tcp_pcb *data_pcb, *cmd_pcb;

    // 1. 绑定数据端口 (8080)
    data_pcb = tcp_new_ip_type(IPADDR_TYPE_ANY);
    tcp_bind(data_pcb, IP_ANY_TYPE, 8080);
    data_pcb = tcp_listen(data_pcb);
    tcp_accept(data_pcb, data_accept_callback);
    xil_printf("Data Server listening on port 8080 (For Images)\r\n");

    // 2. 绑定控制端口 (8081)
    cmd_pcb = tcp_new_ip_type(IPADDR_TYPE_ANY);
    tcp_bind(cmd_pcb, IP_ANY_TYPE, 8081);
    cmd_pcb = tcp_listen(cmd_pcb);
    tcp_accept(cmd_pcb, cmd_accept_callback);
    xil_printf("Cmd Server listening on port 8081 (For Commands)\r\n");

    return 0;
}
