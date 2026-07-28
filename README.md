# Camera Link 图像发送系统

基于 Xilinx Zynq UltraScale+ MPSoC（xczu15eg-ffvb1156-2-i） 的 Camera Link 图像源/模拟器。PC 端通过以太网将图像数据发送到 FPGA，FPGA 将图像存储在 DDR4 中，并通过自定义 Camera Link 发送接口以 LVDS 信号连续输出。

## 系统架构

```
┌──────────────┐   TCP/以太网    ┌──────────────────────────────┐    Camera Link    ┌──────────┐
│  PC (send.py) │ ──────────────> │  Zynq UltraScale+ MPSoC      │ ────────────────> │ 采集卡    │
│               │  8080: 图像数据 │  ARM Cortex-A53 (lwIP)       │   Base mode       │ /显示器   │
│  Tkinter GUI  │  8081: 控制命令 │  VDMA → Camera Link TX RTL  │   1-tap, 16-bit   │          │
└──────────────┘                 └──────────────────────────────┘                   └──────────┘
```

## 目录结构

```
send_Enhance/
├── send.py                  # PC 端 Python GUI 应用程序
├── images/                  # 测试图像数据集
├── vivado/                  # FPGA 硬件工程
│   ├── rtl/                 # 自定义 Verilog RTL 源码
│   │   ├── camlink_tx_wrapper.v   # Camera Link TX 顶层模块
│   │   ├── cl_tx_remap.v          # Camera Link 协议像素重映射
│   │   ├── tx_channel_7to1.v      # 7:1 串行化通道
│   │   ├── tx_clkgen_7to1.v       # TX 时钟生成 (MMCM)
│   │   └── tx_piso_7to1.v         # 并串转换 (OSERDES + LVDS)
│   └── project_1/           # Vivado 工程文件及约束
└── vitis/                   # FPGA 嵌入式软件工程
    ├── send3/               # 平台工程 (FSBL, PMU)
    └── test4/               # 主应用工程 (bare-metal)
        └── src/
            ├── main.c       # 主程序入口 (VDMA/VTC 初始化, 主循环)
            ├── echo.c       # TCP 双端口服务 (8080/8081)
            ├── platform.c   # 平台初始化 (缓存/中断/lwIP)
            ├── sfp.c        # SFP PHY I2C 初始化
            ├── si5324.c     # Si5324 时钟发生器 I2C 配置
            └── lscript.ld   # 链接脚本
```

## 功能特性

- **PC 端**：Tkinter 图形界面，支持选择图像文件夹、通过 TCP 批量上传图像、可调帧率（1-400 FPS）循环播放
- **FPGA 端**：lwIP TCP/IP 协议栈，双端口服务（8080 数据 / 8081 命令），VDMA 帧缓冲无缝热切换
- **硬件**：Camera Link Base 模式，1-tap，16-bit 位深，4 对 LVDS 数据 + 1 对 LVDS 时钟输出
- **存储**：DDR 中最多缓存 1000 张 256×256 图像，支持 STOP/PLAY 实时切换

## 数据流

1. PC 端加载图像，OpenCV 灰度读取 → 缩放到 256×256 → 8-bit 转 16-bit → TCP 发送
2. FPGA 端在 8080 端口接收原始像素数据，存入 DDR (`0x800000000` 起始地址)
3. FPGA 端在 8081 端口接收 `PLAY:<index>` / `STOP` 命令
4. 主循环更新 VDMA 帧缓冲地址，VDMA 通过 AXI4-Stream 输出像素
5. Camera Link TX RTL 进行协议重映射和 7:1 串行化，通过 LVDS 输出

## 硬件参数

| 参数 | 值 |
|------|-----|
| 平台 | Xilinx Zynq UltraScale+ MPSoC |
| Camera Link 模式 | Base, 1-tap, 16-bit |
| 图像分辨率 | 256 × 256 |
| 像素时钟 | 64 MHz |
| VTC 时序 | HTotal=320, VTotal=500 (~400Hz 物理帧率) |
| 系统时钟 | 200 MHz (外部差分) |
| 复位 | 低电平有效 |

## 环境依赖

**PC 端 (Python 3)**

```
pip install opencv-python numpy
```

**FPGA 端**

- Xilinx Vivado (硬件综合/实现)
- Xilinx Vitis (嵌入式软件开发)
- lwIP 2.1.1 库
- 硬件平台: ZynqMP Cortex-A53 (bare-metal)

## 使用方法

### PC 端

```bash
python send.py
```

1. 点击「浏览图库」选择包含 PNG/JPG 图像的文件夹
2. 点击「开始载入」将图像通过 TCP 发送至 FPGA
3. 调整帧率滑块，点击「启动输出」开始播放

FPGA 默认 IP 为 `192.168.1.10`，可在 `send.py` 顶部修改。

### FPGA 端

1. 使用 Vivado 打开 `vivado/project_1/project_1.xpr`，综合并生成比特流
2. 导出 XSA 文件至 `vitis/send3/hw/`
3. 使用 Vitis 导入 `vitis/test4` 工程，编译并运行在 ZynqMP 上

## License

MIT License

hello
