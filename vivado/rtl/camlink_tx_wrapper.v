`timescale 1ps / 1ps

module camlink_tx_wrapper (
    // 全局信号
    input RST,    // (i) 
    input TX_CLK, // (i) 像素时钟输入 (64 MHz)

    // 用户逻辑接口 (来自 Camera/ISP)
    input        TX_PX_FVAL,  // (i) 帧有效 (Frame Valid)
    input        TX_PX_LVAL,  // (i) 行有效 (Line Valid)
    // 16bit 红外数据输入：通常使用低16位 [15:0]
    input [63:0] TX_PX_DATA,  // (i) 像素数据 

    // Camera Link 物理接口 (输出到连接器)
    output       CA_X_CLK_P,  // (o) 差分时钟 P
    output       CA_X_CLK_N,  // (o) 差分时钟 N
    output [3:0] CA_X_DAT_P,  // (o) 差分数据 P (4对)
    output [3:0] CA_X_DAT_N   // (o) 差分数据 N (4对)
);

  // ---------------------------------------------------------------------
  // 参数定义
  // ---------------------------------------------------------------------
  // 1. 时钟周期计算
  // 1000 / 64.0 MHz = 15.625 ns
  localparam real P_CLK_PERIOD = 15.625;

  // 2. 模式设置
  // TX_MODE: Base Mode, 1-tap, 16-bit 
  // 对应 cl_tx_remap 中的定义 P_M1T16 = 16'h0110
  localparam [15:0] P_TX_MODE_BASE_16BIT = 16'h0110;


  // ---------------------------------------------------------------------
  // 内部信号
  // ---------------------------------------------------------------------
  wire        s_px_clk;  // 内部像素时钟 (1x, 64MHz)
  wire        s_clkdiv2;  // 序列化时钟 (3.5x, 224MHz)
  wire        s_clkdiv4;  // 序列化时钟 (1.75x, 112MHz)
  wire        s_cmt_locked;  // MMCM/PLL 锁定信号

  reg  [ 3:0] r_px_locked_sync;
  wire        s_px_reset;  // 内部逻辑复位 (同步于像素时钟)

  // Remap 模块输出的 Camera Link 格式数据 (X Channel Only)
  wire [27:0] s_remap_x_data;
  wire [27:0] s_remap_y_data_dummy;  // Base模式未使用
  wire [27:0] s_remap_z_data_dummy;  // Base模式未使用


  // ---------------------------------------------------------------------
  // 1. 时钟生成 (Clock Generation)
  // ---------------------------------------------------------------------
  // 输入 64MHz -> 输出 64MHz (px), 224MHz (div2), 112MHz (div4)
  tx_clkgen_7to1 #(
      .CLKIN_PERIOD(P_CLK_PERIOD),  // 设置为 15.625 ns
      .USE_PLL     ("FALSE")        // 使用 MMCM
  ) u_tx_clkgen (
      .clkin     (TX_CLK),       // (i) 64.0 MHz 输入
      .reset     (RST),          // (i)
      .px_clk    (s_px_clk),     // (o) 1x 像素时钟
      .tx_clkdiv2(s_clkdiv2),    // (o) 3.5x 时钟
      .tx_clkdiv4(s_clkdiv4),    // (o) 1.75x 时钟
      .cmt_locked(s_cmt_locked)  // (o)
  );

  // ---------------------------------------------------------------------
  // 2. 复位同步 (Reset Synchronization)
  // ---------------------------------------------------------------------
  // 将 MMCM 的锁定信号同步到像素时钟域
  always @(posedge s_px_clk or negedge s_cmt_locked) begin
    if (!s_cmt_locked) begin
      r_px_locked_sync <= 4'b0000;
    end else begin
      r_px_locked_sync <= {1'b1, r_px_locked_sync[3:1]};
    end
  end

  // 当 MMCM 未锁定或刚锁定时，保持复位有效
  assign s_px_reset = !r_px_locked_sync[0];


  // ---------------------------------------------------------------------
  // 3. 协议层映射 (Protocol Remapping)
  // ---------------------------------------------------------------------
  // 关键修改：TX_MODE 设置为 16-bit 模式
  cl_tx_remap u_cl_tx_remap (
      .TX_CLK (s_px_clk),             // (i)
      .TX_MODE(P_TX_MODE_BASE_16BIT), // (i) 设置为 16bit 模式 (16'h0110)

      .TX_PX_FVAL(TX_PX_FVAL),  // (i)
      .TX_PX_LVAL(TX_PX_LVAL),  // (i)
      .TX_PX_DATA(TX_PX_DATA),  // (i) 取 [15:0] 作为有效数据

      .TX_X_DATA(s_remap_x_data),        // (o) Base模式数据
      .TX_Y_DATA(s_remap_y_data_dummy),  // (o)
      .TX_Z_DATA(s_remap_z_data_dummy)   // (o)
  );
  

  // ---------------------------------------------------------------------
  // 4. 物理层发送 (PHY Serialization) - Channel X
  // ---------------------------------------------------------------------
  tx_channel_7to1 #(
      .LINES       (4),                 // Data Lanes = 4
      .DATA_FORMAT ("PER_LINE"),        // 保持默认
      .CLK_PATTERN (7'b0011100),        // 标准 Camera Link 时钟占空比模式 7'b1100011
      .TX_SWAP_MASK(5'h1F),             // 默认为0，如PCB有PN反转需求可在此修改
      .SIM_DEVICE  ("ULTRASCALE_PLUS")  // 确认器件是 US 还是 US+
  ) u_tx_channel_x (
      .px_data   (s_remap_x_data),  // (i) 28-bit 并行数据
      .px_reset  (s_px_reset),      // (i)
      .px_clk    (s_px_clk),        // (i)
      .tx_clkdiv2(s_clkdiv2),       // (i)
      .tx_clkdiv4(s_clkdiv4),       // (i)

      .tx_clk_p(CA_X_CLK_P),  // (o) 输出时钟
      .tx_clk_n(CA_X_CLK_N),  // (o)
      .tx_out_p(CA_X_DAT_P),  // (o) 输出数据
      .tx_out_n(CA_X_DAT_N)   // (o)
  );

endmodule
