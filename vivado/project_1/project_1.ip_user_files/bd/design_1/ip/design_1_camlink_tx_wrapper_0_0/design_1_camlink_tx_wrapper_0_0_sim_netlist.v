// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Sat May  2 10:18:42 2026
// Host        : xiaonian running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/19916/Desktop/send3/vivado/project_1/project_1.gen/sources_1/bd/design_1/ip/design_1_camlink_tx_wrapper_0_0/design_1_camlink_tx_wrapper_0_0_sim_netlist.v
// Design      : design_1_camlink_tx_wrapper_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu15eg-ffvb1156-2-i
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_camlink_tx_wrapper_0_0,camlink_tx_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "camlink_tx_wrapper,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module design_1_camlink_tx_wrapper_0_0
   (RST,
    TX_CLK,
    TX_PX_FVAL,
    TX_PX_LVAL,
    TX_PX_DATA,
    CA_X_CLK_P,
    CA_X_CLK_N,
    CA_X_DAT_P,
    CA_X_DAT_N);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input RST;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 TX_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TX_CLK, FREQ_HZ 62744473, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input TX_CLK;
  input TX_PX_FVAL;
  input TX_PX_LVAL;
  input [63:0]TX_PX_DATA;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CA_X_CLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CA_X_CLK_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_camlink_tx_wrapper_0_0_CA_X_CLK_P, INSERT_VIP 0" *) output CA_X_CLK_P;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CA_X_CLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CA_X_CLK_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_camlink_tx_wrapper_0_0_CA_X_CLK_N, INSERT_VIP 0" *) output CA_X_CLK_N;
  output [3:0]CA_X_DAT_P;
  output [3:0]CA_X_DAT_N;

  (* SLEW = "SLOW" *) wire CA_X_CLK_N;
  (* SLEW = "SLOW" *) wire CA_X_CLK_P;
  (* SLEW = "SLOW" *) wire [3:0]CA_X_DAT_N;
  (* SLEW = "SLOW" *) wire [3:0]CA_X_DAT_P;
  wire RST;
  wire TX_CLK;
  wire [63:0]TX_PX_DATA;
  wire TX_PX_FVAL;
  wire TX_PX_LVAL;

  design_1_camlink_tx_wrapper_0_0_camlink_tx_wrapper inst
       (.CA_X_CLK_N(CA_X_CLK_N),
        .CA_X_CLK_P(CA_X_CLK_P),
        .CA_X_DAT_N(CA_X_DAT_N),
        .CA_X_DAT_P(CA_X_DAT_P),
        .RST(RST),
        .TX_CLK(TX_CLK),
        .TX_PX_DATA(TX_PX_DATA[15:0]),
        .TX_PX_FVAL(TX_PX_FVAL),
        .TX_PX_LVAL(TX_PX_LVAL));
endmodule

(* ORIG_REF_NAME = "camlink_tx_wrapper" *) 
module design_1_camlink_tx_wrapper_0_0_camlink_tx_wrapper
   (CA_X_DAT_P,
    CA_X_DAT_N,
    CA_X_CLK_P,
    CA_X_CLK_N,
    TX_PX_DATA,
    TX_PX_LVAL,
    TX_PX_FVAL,
    TX_CLK,
    RST);
  output [3:0]CA_X_DAT_P;
  output [3:0]CA_X_DAT_N;
  output CA_X_CLK_P;
  output CA_X_CLK_N;
  input [15:0]TX_PX_DATA;
  input TX_PX_LVAL;
  input TX_PX_FVAL;
  input TX_CLK;
  input RST;

  wire CA_X_CLK_N;
  wire CA_X_CLK_P;
  wire [3:0]CA_X_DAT_N;
  wire [3:0]CA_X_DAT_P;
  wire RST;
  wire TX_CLK;
  wire [15:0]TX_PX_DATA;
  wire TX_PX_FVAL;
  wire TX_PX_LVAL;
  wire \r_px_locked_sync[3]_i_1_n_0 ;
  wire \r_px_locked_sync_reg_n_0_[0] ;
  wire \r_px_locked_sync_reg_n_0_[1] ;
  wire \r_px_locked_sync_reg_n_0_[2] ;
  wire \r_px_locked_sync_reg_n_0_[3] ;
  wire s_clkdiv2;
  wire s_clkdiv4;
  wire s_cmt_locked;
  wire s_px_clk;
  wire \txd[0].piso/D0 ;
  wire \txd[1].piso/D0 ;
  wire \txd[3].piso/D0 ;
  wire u_cl_tx_remap_n_0;
  wire u_cl_tx_remap_n_1;
  wire u_cl_tx_remap_n_10;
  wire u_cl_tx_remap_n_12;
  wire u_cl_tx_remap_n_13;
  wire u_cl_tx_remap_n_14;
  wire u_cl_tx_remap_n_15;
  wire u_cl_tx_remap_n_16;
  wire u_cl_tx_remap_n_2;
  wire u_cl_tx_remap_n_3;
  wire u_cl_tx_remap_n_4;
  wire u_cl_tx_remap_n_5;
  wire u_cl_tx_remap_n_7;
  wire u_cl_tx_remap_n_8;
  wire u_cl_tx_remap_n_9;

  LUT1 #(
    .INIT(2'h1)) 
    \r_px_locked_sync[3]_i_1 
       (.I0(s_cmt_locked),
        .O(\r_px_locked_sync[3]_i_1_n_0 ));
  FDCE \r_px_locked_sync_reg[0] 
       (.C(s_px_clk),
        .CE(1'b1),
        .CLR(\r_px_locked_sync[3]_i_1_n_0 ),
        .D(\r_px_locked_sync_reg_n_0_[1] ),
        .Q(\r_px_locked_sync_reg_n_0_[0] ));
  FDCE \r_px_locked_sync_reg[1] 
       (.C(s_px_clk),
        .CE(1'b1),
        .CLR(\r_px_locked_sync[3]_i_1_n_0 ),
        .D(\r_px_locked_sync_reg_n_0_[2] ),
        .Q(\r_px_locked_sync_reg_n_0_[1] ));
  FDCE \r_px_locked_sync_reg[2] 
       (.C(s_px_clk),
        .CE(1'b1),
        .CLR(\r_px_locked_sync[3]_i_1_n_0 ),
        .D(\r_px_locked_sync_reg_n_0_[3] ),
        .Q(\r_px_locked_sync_reg_n_0_[2] ));
  FDCE \r_px_locked_sync_reg[3] 
       (.C(s_px_clk),
        .CE(1'b1),
        .CLR(\r_px_locked_sync[3]_i_1_n_0 ),
        .D(1'b1),
        .Q(\r_px_locked_sync_reg_n_0_[3] ));
  design_1_camlink_tx_wrapper_0_0_cl_tx_remap u_cl_tx_remap
       (.D0(\txd[0].piso/D0 ),
        .D0_0(\txd[1].piso/D0 ),
        .D0_1(\txd[3].piso/D0 ),
        .TX_PX_DATA(TX_PX_DATA),
        .TX_PX_FVAL(TX_PX_FVAL),
        .TX_PX_LVAL(TX_PX_LVAL),
        .px_clk(s_px_clk),
        .\r_tx_data_x_reg[0]_0 (u_cl_tx_remap_n_0),
        .\r_tx_data_x_reg[10]_0 (u_cl_tx_remap_n_8),
        .\r_tx_data_x_reg[11]_0 (u_cl_tx_remap_n_9),
        .\r_tx_data_x_reg[12]_0 (u_cl_tx_remap_n_10),
        .\r_tx_data_x_reg[15]_0 (u_cl_tx_remap_n_12),
        .\r_tx_data_x_reg[16]_0 (u_cl_tx_remap_n_13),
        .\r_tx_data_x_reg[1]_0 (u_cl_tx_remap_n_1),
        .\r_tx_data_x_reg[24]_0 (u_cl_tx_remap_n_14),
        .\r_tx_data_x_reg[25]_0 (u_cl_tx_remap_n_15),
        .\r_tx_data_x_reg[26]_0 (u_cl_tx_remap_n_16),
        .\r_tx_data_x_reg[2]_0 (u_cl_tx_remap_n_2),
        .\r_tx_data_x_reg[3]_0 (u_cl_tx_remap_n_3),
        .\r_tx_data_x_reg[4]_0 (u_cl_tx_remap_n_4),
        .\r_tx_data_x_reg[5]_0 (u_cl_tx_remap_n_5),
        .\r_tx_data_x_reg[9]_0 (u_cl_tx_remap_n_7));
  design_1_camlink_tx_wrapper_0_0_tx_channel_7to1 u_tx_channel_x
       (.CA_X_CLK_N(CA_X_CLK_N),
        .CA_X_CLK_P(CA_X_CLK_P),
        .CA_X_DAT_N(CA_X_DAT_N),
        .CA_X_DAT_P(CA_X_DAT_P),
        .D0(\txd[0].piso/D0 ),
        .D0_0(\txd[1].piso/D0 ),
        .D0_1(\txd[3].piso/D0 ),
        .Q(\r_px_locked_sync_reg_n_0_[0] ),
        .px_clk(s_px_clk),
        .\rd_last_reg[1] (u_cl_tx_remap_n_1),
        .\rd_last_reg[1]_0 (u_cl_tx_remap_n_12),
        .\rd_last_reg[2] (u_cl_tx_remap_n_2),
        .\rd_last_reg[2]_0 (u_cl_tx_remap_n_7),
        .\rd_last_reg[2]_1 (u_cl_tx_remap_n_13),
        .\rd_last_reg[3] (u_cl_tx_remap_n_3),
        .\rd_last_reg[3]_0 (u_cl_tx_remap_n_8),
        .\rd_last_reg[3]_1 (u_cl_tx_remap_n_14),
        .\rd_last_reg[4] (u_cl_tx_remap_n_4),
        .\rd_last_reg[4]_0 (u_cl_tx_remap_n_9),
        .\rd_last_reg[4]_1 (u_cl_tx_remap_n_15),
        .\rd_last_reg[5] (u_cl_tx_remap_n_5),
        .\rd_last_reg[5]_0 (u_cl_tx_remap_n_10),
        .\rd_last_reg[5]_1 (u_cl_tx_remap_n_16),
        .tx_clkdiv2(s_clkdiv2),
        .tx_clkdiv4(s_clkdiv4),
        .\tx_data[3]_i_3 (u_cl_tx_remap_n_0));
  design_1_camlink_tx_wrapper_0_0_tx_clkgen_7to1 u_tx_clkgen
       (.RST(RST),
        .TX_CLK(TX_CLK),
        .cmt_locked(s_cmt_locked),
        .px_clk(s_px_clk),
        .tx_clkdiv2(s_clkdiv2),
        .tx_clkdiv4(s_clkdiv4));
endmodule

(* ORIG_REF_NAME = "cl_tx_remap" *) 
module design_1_camlink_tx_wrapper_0_0_cl_tx_remap
   (\r_tx_data_x_reg[0]_0 ,
    \r_tx_data_x_reg[1]_0 ,
    \r_tx_data_x_reg[2]_0 ,
    \r_tx_data_x_reg[3]_0 ,
    \r_tx_data_x_reg[4]_0 ,
    \r_tx_data_x_reg[5]_0 ,
    D0,
    \r_tx_data_x_reg[9]_0 ,
    \r_tx_data_x_reg[10]_0 ,
    \r_tx_data_x_reg[11]_0 ,
    \r_tx_data_x_reg[12]_0 ,
    D0_0,
    \r_tx_data_x_reg[15]_0 ,
    \r_tx_data_x_reg[16]_0 ,
    \r_tx_data_x_reg[24]_0 ,
    \r_tx_data_x_reg[25]_0 ,
    \r_tx_data_x_reg[26]_0 ,
    D0_1,
    px_clk,
    TX_PX_DATA,
    TX_PX_LVAL,
    TX_PX_FVAL);
  output \r_tx_data_x_reg[0]_0 ;
  output \r_tx_data_x_reg[1]_0 ;
  output \r_tx_data_x_reg[2]_0 ;
  output \r_tx_data_x_reg[3]_0 ;
  output \r_tx_data_x_reg[4]_0 ;
  output \r_tx_data_x_reg[5]_0 ;
  output D0;
  output \r_tx_data_x_reg[9]_0 ;
  output \r_tx_data_x_reg[10]_0 ;
  output \r_tx_data_x_reg[11]_0 ;
  output \r_tx_data_x_reg[12]_0 ;
  output D0_0;
  output \r_tx_data_x_reg[15]_0 ;
  output \r_tx_data_x_reg[16]_0 ;
  output \r_tx_data_x_reg[24]_0 ;
  output \r_tx_data_x_reg[25]_0 ;
  output \r_tx_data_x_reg[26]_0 ;
  output D0_1;
  input px_clk;
  input [15:0]TX_PX_DATA;
  input TX_PX_LVAL;
  input TX_PX_FVAL;

  wire D0;
  wire D0_0;
  wire D0_1;
  wire [15:0]TX_PX_DATA;
  wire TX_PX_FVAL;
  wire TX_PX_LVAL;
  wire px_clk;
  wire \r_data_gen_x_reg_n_0_[0] ;
  wire \r_data_gen_x_reg_n_0_[10] ;
  wire \r_data_gen_x_reg_n_0_[11] ;
  wire \r_data_gen_x_reg_n_0_[12] ;
  wire \r_data_gen_x_reg_n_0_[13] ;
  wire \r_data_gen_x_reg_n_0_[14] ;
  wire \r_data_gen_x_reg_n_0_[1] ;
  wire \r_data_gen_x_reg_n_0_[24] ;
  wire \r_data_gen_x_reg_n_0_[25] ;
  wire \r_data_gen_x_reg_n_0_[27] ;
  wire \r_data_gen_x_reg_n_0_[2] ;
  wire \r_data_gen_x_reg_n_0_[3] ;
  wire \r_data_gen_x_reg_n_0_[4] ;
  wire \r_data_gen_x_reg_n_0_[5] ;
  wire \r_data_gen_x_reg_n_0_[6] ;
  wire \r_data_gen_x_reg_n_0_[7] ;
  wire \r_data_gen_x_reg_n_0_[8] ;
  wire \r_data_gen_x_reg_n_0_[9] ;
  wire \r_data_to_dev_x_reg[0]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[10]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[11]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[12]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[13]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[15]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[16]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[1]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[24]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[25]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[26]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[27]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[2]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[3]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[4]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[5]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[6]_srl2_n_0 ;
  wire \r_data_to_dev_x_reg[9]_srl2_n_0 ;
  wire \r_tx_data_x_reg[0]_0 ;
  wire \r_tx_data_x_reg[10]_0 ;
  wire \r_tx_data_x_reg[11]_0 ;
  wire \r_tx_data_x_reg[12]_0 ;
  wire \r_tx_data_x_reg[15]_0 ;
  wire \r_tx_data_x_reg[16]_0 ;
  wire \r_tx_data_x_reg[1]_0 ;
  wire \r_tx_data_x_reg[24]_0 ;
  wire \r_tx_data_x_reg[25]_0 ;
  wire \r_tx_data_x_reg[26]_0 ;
  wire \r_tx_data_x_reg[2]_0 ;
  wire \r_tx_data_x_reg[3]_0 ;
  wire \r_tx_data_x_reg[4]_0 ;
  wire \r_tx_data_x_reg[5]_0 ;
  wire \r_tx_data_x_reg[9]_0 ;
  wire [27:0]s_remap_x_data;

  LUT1 #(
    .INIT(2'h1)) 
    \bit[0].mem_i_1 
       (.I0(s_remap_x_data[0]),
        .O(\r_tx_data_x_reg[0]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[0].mem_i_1__0 
       (.I0(s_remap_x_data[16]),
        .O(\r_tx_data_x_reg[16]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[1].mem_i_1 
       (.I0(s_remap_x_data[1]),
        .O(\r_tx_data_x_reg[1]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[1].mem_i_1__0 
       (.I0(s_remap_x_data[15]),
        .O(\r_tx_data_x_reg[15]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[2].mem_i_1 
       (.I0(s_remap_x_data[2]),
        .O(\r_tx_data_x_reg[2]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[2].mem_i_1__0 
       (.I0(s_remap_x_data[9]),
        .O(\r_tx_data_x_reg[9]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[3].mem_i_1 
       (.I0(s_remap_x_data[3]),
        .O(\r_tx_data_x_reg[3]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[3].mem_i_1__0 
       (.I0(s_remap_x_data[10]),
        .O(\r_tx_data_x_reg[10]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[3].mem_i_1__1 
       (.I0(s_remap_x_data[24]),
        .O(\r_tx_data_x_reg[24]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[4].mem_i_1 
       (.I0(s_remap_x_data[4]),
        .O(\r_tx_data_x_reg[4]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[4].mem_i_1__0 
       (.I0(s_remap_x_data[11]),
        .O(\r_tx_data_x_reg[11]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[4].mem_i_1__1 
       (.I0(s_remap_x_data[25]),
        .O(\r_tx_data_x_reg[25]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[5].mem_i_1 
       (.I0(s_remap_x_data[5]),
        .O(\r_tx_data_x_reg[5]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[5].mem_i_1__0 
       (.I0(s_remap_x_data[12]),
        .O(\r_tx_data_x_reg[12]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[5].mem_i_1__1 
       (.I0(s_remap_x_data[26]),
        .O(\r_tx_data_x_reg[26]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[6].mem_i_1 
       (.I0(s_remap_x_data[6]),
        .O(D0));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[6].mem_i_1__0 
       (.I0(s_remap_x_data[13]),
        .O(D0_0));
  LUT1 #(
    .INIT(2'h1)) 
    \bit[6].mem_i_1__1 
       (.I0(s_remap_x_data[27]),
        .O(D0_1));
  FDRE \r_data_gen_x_reg[0] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[0]),
        .Q(\r_data_gen_x_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[10] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[14]),
        .Q(\r_data_gen_x_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[11] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[15]),
        .Q(\r_data_gen_x_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[12] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[11]),
        .Q(\r_data_gen_x_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[13] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[12]),
        .Q(\r_data_gen_x_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[14] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[13]),
        .Q(\r_data_gen_x_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[1] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[1]),
        .Q(\r_data_gen_x_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[24] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_LVAL),
        .Q(\r_data_gen_x_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[25] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_FVAL),
        .Q(\r_data_gen_x_reg_n_0_[25] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[27] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[6]),
        .Q(\r_data_gen_x_reg_n_0_[27] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[2] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[2]),
        .Q(\r_data_gen_x_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[3] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[3]),
        .Q(\r_data_gen_x_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[4] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[4]),
        .Q(\r_data_gen_x_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[5] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[7]),
        .Q(\r_data_gen_x_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[6] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[5]),
        .Q(\r_data_gen_x_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[7] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[8]),
        .Q(\r_data_gen_x_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[8] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[9]),
        .Q(\r_data_gen_x_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \r_data_gen_x_reg[9] 
       (.C(px_clk),
        .CE(1'b1),
        .D(TX_PX_DATA[10]),
        .Q(\r_data_gen_x_reg_n_0_[9] ),
        .R(1'b0));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[0]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[0]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[7] ),
        .Q(\r_data_to_dev_x_reg[0]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[10]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[10]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[13] ),
        .Q(\r_data_to_dev_x_reg[10]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[11]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[11]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[12] ),
        .Q(\r_data_to_dev_x_reg[11]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[12]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[12]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[9] ),
        .Q(\r_data_to_dev_x_reg[12]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[13]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[13]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[8] ),
        .Q(\r_data_to_dev_x_reg[13]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[15]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[15]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[25] ),
        .Q(\r_data_to_dev_x_reg[15]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[16]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[16]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[24] ),
        .Q(\r_data_to_dev_x_reg[16]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[1]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[1]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[6] ),
        .Q(\r_data_to_dev_x_reg[1]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[24]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[24]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[11] ),
        .Q(\r_data_to_dev_x_reg[24]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[25]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[25]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[10] ),
        .Q(\r_data_to_dev_x_reg[25]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[26]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[26]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[5] ),
        .Q(\r_data_to_dev_x_reg[26]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[27]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[27]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[27] ),
        .Q(\r_data_to_dev_x_reg[27]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[2]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[2]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[4] ),
        .Q(\r_data_to_dev_x_reg[2]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[3]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[3]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[3] ),
        .Q(\r_data_to_dev_x_reg[3]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[4]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[4]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[2] ),
        .Q(\r_data_to_dev_x_reg[4]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[5]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[5]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[1] ),
        .Q(\r_data_to_dev_x_reg[5]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[6]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[6]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[0] ),
        .Q(\r_data_to_dev_x_reg[6]_srl2_n_0 ));
  (* srl_bus_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg " *) 
  (* srl_name = "\inst/u_cl_tx_remap/r_data_to_dev_x_reg[9]_srl2 " *) 
  SRL16E \r_data_to_dev_x_reg[9]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(px_clk),
        .D(\r_data_gen_x_reg_n_0_[14] ),
        .Q(\r_data_to_dev_x_reg[9]_srl2_n_0 ));
  FDRE \r_tx_data_x_reg[0] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[0]_srl2_n_0 ),
        .Q(s_remap_x_data[0]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[10] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[10]_srl2_n_0 ),
        .Q(s_remap_x_data[10]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[11] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[11]_srl2_n_0 ),
        .Q(s_remap_x_data[11]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[12] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[12]_srl2_n_0 ),
        .Q(s_remap_x_data[12]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[13] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[13]_srl2_n_0 ),
        .Q(s_remap_x_data[13]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[15] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[15]_srl2_n_0 ),
        .Q(s_remap_x_data[15]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[16] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[16]_srl2_n_0 ),
        .Q(s_remap_x_data[16]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[1] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[1]_srl2_n_0 ),
        .Q(s_remap_x_data[1]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[24] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[24]_srl2_n_0 ),
        .Q(s_remap_x_data[24]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[25] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[25]_srl2_n_0 ),
        .Q(s_remap_x_data[25]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[26] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[26]_srl2_n_0 ),
        .Q(s_remap_x_data[26]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[27] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[27]_srl2_n_0 ),
        .Q(s_remap_x_data[27]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[2] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[2]_srl2_n_0 ),
        .Q(s_remap_x_data[2]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[3] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[3]_srl2_n_0 ),
        .Q(s_remap_x_data[3]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[4] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[4]_srl2_n_0 ),
        .Q(s_remap_x_data[4]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[5] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[5]_srl2_n_0 ),
        .Q(s_remap_x_data[5]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[6] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[6]_srl2_n_0 ),
        .Q(s_remap_x_data[6]),
        .R(1'b0));
  FDRE \r_tx_data_x_reg[9] 
       (.C(px_clk),
        .CE(1'b1),
        .D(\r_data_to_dev_x_reg[9]_srl2_n_0 ),
        .Q(s_remap_x_data[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "tx_channel_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_channel_7to1
   (CA_X_DAT_P,
    CA_X_DAT_N,
    CA_X_CLK_P,
    CA_X_CLK_N,
    px_clk,
    \tx_data[3]_i_3 ,
    Q,
    \rd_last_reg[1] ,
    \rd_last_reg[2] ,
    \rd_last_reg[3] ,
    \rd_last_reg[4] ,
    \rd_last_reg[5] ,
    D0,
    tx_clkdiv2,
    tx_clkdiv4,
    \rd_last_reg[2]_0 ,
    \rd_last_reg[3]_0 ,
    \rd_last_reg[4]_0 ,
    \rd_last_reg[5]_0 ,
    D0_0,
    \rd_last_reg[2]_1 ,
    \rd_last_reg[1]_0 ,
    \rd_last_reg[3]_1 ,
    \rd_last_reg[4]_1 ,
    \rd_last_reg[5]_1 ,
    D0_1);
  output [3:0]CA_X_DAT_P;
  output [3:0]CA_X_DAT_N;
  output CA_X_CLK_P;
  output CA_X_CLK_N;
  input px_clk;
  input \tx_data[3]_i_3 ;
  input [0:0]Q;
  input \rd_last_reg[1] ;
  input \rd_last_reg[2] ;
  input \rd_last_reg[3] ;
  input \rd_last_reg[4] ;
  input \rd_last_reg[5] ;
  input D0;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input \rd_last_reg[2]_0 ;
  input \rd_last_reg[3]_0 ;
  input \rd_last_reg[4]_0 ;
  input \rd_last_reg[5]_0 ;
  input D0_0;
  input \rd_last_reg[2]_1 ;
  input \rd_last_reg[1]_0 ;
  input \rd_last_reg[3]_1 ;
  input \rd_last_reg[4]_1 ;
  input \rd_last_reg[5]_1 ;
  input D0_1;

  wire CA_X_CLK_N;
  wire CA_X_CLK_P;
  wire [3:0]CA_X_DAT_N;
  wire [3:0]CA_X_DAT_P;
  wire D0;
  wire D0_0;
  wire D0_1;
  wire [0:0]Q;
  wire RST0;
  wire clear;
  wire px_clk;
  wire \rd_last_reg[1] ;
  wire \rd_last_reg[1]_0 ;
  wire \rd_last_reg[2] ;
  wire \rd_last_reg[2]_0 ;
  wire \rd_last_reg[2]_1 ;
  wire \rd_last_reg[3] ;
  wire \rd_last_reg[3]_0 ;
  wire \rd_last_reg[3]_1 ;
  wire \rd_last_reg[4] ;
  wire \rd_last_reg[4]_0 ;
  wire \rd_last_reg[4]_1 ;
  wire \rd_last_reg[5] ;
  wire \rd_last_reg[5]_0 ;
  wire \rd_last_reg[5]_1 ;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire \tx_data[3]_i_3 ;
  wire \tx_enable_sync_reg_n_0_[0] ;
  wire \tx_enable_sync_reg_n_0_[1] ;
  wire \tx_enable_sync_reg_n_0_[2] ;
  wire \tx_enable_sync_reg_n_0_[3] ;
  wire \tx_enable_sync_reg_n_0_[4] ;
  wire \tx_enable_sync_reg_n_0_[5] ;
  wire \tx_enable_sync_reg_n_0_[6] ;
  wire \tx_enable_sync_reg_n_0_[7] ;
  wire [3:0]wr_addr_reg;

  FDCE \tx_enable_sync_reg[0] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[1] ),
        .Q(\tx_enable_sync_reg_n_0_[0] ));
  FDCE \tx_enable_sync_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[2] ),
        .Q(\tx_enable_sync_reg_n_0_[1] ));
  FDCE \tx_enable_sync_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[3] ),
        .Q(\tx_enable_sync_reg_n_0_[2] ));
  FDCE \tx_enable_sync_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[4] ),
        .Q(\tx_enable_sync_reg_n_0_[3] ));
  FDCE \tx_enable_sync_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[5] ),
        .Q(\tx_enable_sync_reg_n_0_[4] ));
  FDCE \tx_enable_sync_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[6] ),
        .Q(\tx_enable_sync_reg_n_0_[5] ));
  FDCE \tx_enable_sync_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(\tx_enable_sync_reg_n_0_[7] ),
        .Q(\tx_enable_sync_reg_n_0_[6] ));
  FDCE \tx_enable_sync_reg[7] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .CLR(clear),
        .D(1'b1),
        .Q(\tx_enable_sync_reg_n_0_[7] ));
  design_1_camlink_tx_wrapper_0_0_tx_piso_7to1__parameterized0 txc_piso
       (.CA_X_CLK_N(CA_X_CLK_N),
        .CA_X_CLK_P(CA_X_CLK_P),
        .Q(Q),
        .RST0(RST0),
        .px_clk(px_clk),
        .\rd_last_reg[1]_0 (wr_addr_reg),
        .tx_clkdiv2(tx_clkdiv2),
        .tx_clkdiv4(tx_clkdiv4),
        .\tx_data_reg[0]_0 (\tx_enable_sync_reg_n_0_[0] ));
  design_1_camlink_tx_wrapper_0_0_tx_piso_7to1 \txd[0].piso 
       (.CA_X_DAT_N(CA_X_DAT_N[0]),
        .CA_X_DAT_P(CA_X_DAT_P[0]),
        .D0(D0),
        .Q(Q),
        .RST0(RST0),
        .SR(clear),
        .out(wr_addr_reg),
        .px_clk(px_clk),
        .\rd_last_reg[1]_0 (\rd_last_reg[1] ),
        .\rd_last_reg[2]_0 (\rd_last_reg[2] ),
        .\rd_last_reg[3]_0 (\rd_last_reg[3] ),
        .\rd_last_reg[4]_0 (\rd_last_reg[4] ),
        .\rd_last_reg[5]_0 (\rd_last_reg[5] ),
        .tx_clkdiv2(tx_clkdiv2),
        .tx_clkdiv4(tx_clkdiv4),
        .\tx_data[3]_i_3_0 (\tx_data[3]_i_3 ),
        .\tx_data_reg[0]_0 (\tx_enable_sync_reg_n_0_[0] ));
  design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_0 \txd[1].piso 
       (.CA_X_DAT_N(CA_X_DAT_N[1]),
        .CA_X_DAT_P(CA_X_DAT_P[1]),
        .D0_0(D0_0),
        .Q(Q),
        .RST0(RST0),
        .out(wr_addr_reg),
        .px_clk(px_clk),
        .\rd_last_reg[2]_0 (\rd_last_reg[2]_0 ),
        .\rd_last_reg[3]_0 (\rd_last_reg[3]_0 ),
        .\rd_last_reg[4]_0 (\rd_last_reg[4]_0 ),
        .\rd_last_reg[5]_0 (\rd_last_reg[5]_0 ),
        .tx_clkdiv2(tx_clkdiv2),
        .tx_clkdiv4(tx_clkdiv4),
        .\tx_data_reg[0]_0 (\tx_enable_sync_reg_n_0_[0] ));
  design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_1 \txd[2].piso 
       (.CA_X_DAT_N(CA_X_DAT_N[2]),
        .CA_X_DAT_P(CA_X_DAT_P[2]),
        .Q(Q),
        .RST0(RST0),
        .out(wr_addr_reg),
        .px_clk(px_clk),
        .\rd_last_reg[1]_0 (\rd_last_reg[1]_0 ),
        .\rd_last_reg[2]_0 (\rd_last_reg[2]_1 ),
        .tx_clkdiv2(tx_clkdiv2),
        .tx_clkdiv4(tx_clkdiv4),
        .\tx_data_reg[0]_0 (\tx_enable_sync_reg_n_0_[0] ));
  design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_2 \txd[3].piso 
       (.CA_X_DAT_N(CA_X_DAT_N[3]),
        .CA_X_DAT_P(CA_X_DAT_P[3]),
        .D0_1(D0_1),
        .Q(Q),
        .RST0(RST0),
        .out(wr_addr_reg),
        .px_clk(px_clk),
        .\rd_last_reg[3]_0 (\rd_last_reg[3]_1 ),
        .\rd_last_reg[4]_0 (\rd_last_reg[4]_1 ),
        .\rd_last_reg[5]_0 (\rd_last_reg[5]_1 ),
        .tx_clkdiv2(tx_clkdiv2),
        .tx_clkdiv4(tx_clkdiv4),
        .\tx_data_reg[0]_0 (\tx_enable_sync_reg_n_0_[0] ));
endmodule

(* ORIG_REF_NAME = "tx_clkgen_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_clkgen_7to1
   (cmt_locked,
    px_clk,
    tx_clkdiv2,
    tx_clkdiv4,
    TX_CLK,
    RST);
  output cmt_locked;
  output px_clk;
  output tx_clkdiv2;
  output tx_clkdiv4;
  input TX_CLK;
  input RST;

  wire RST;
  wire TX_CLK;
  wire cmt_locked;
  wire px_clk;
  wire px_pllmmcm;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire tx_pllmmcm_div2;
  wire NLW_tx_mmcm_CDDCDONE_UNCONNECTED;
  wire NLW_tx_mmcm_CLKFBOUTB_UNCONNECTED;
  wire NLW_tx_mmcm_CLKFBSTOPPED_UNCONNECTED;
  wire NLW_tx_mmcm_CLKINSTOPPED_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT0B_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT1_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT1B_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT2_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT2B_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT3_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT3B_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT4_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT5_UNCONNECTED;
  wire NLW_tx_mmcm_CLKOUT6_UNCONNECTED;
  wire NLW_tx_mmcm_DRDY_UNCONNECTED;
  wire NLW_tx_mmcm_PSDONE_UNCONNECTED;
  wire [15:0]NLW_tx_mmcm_DO_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  (* XILINX_LEGACY_PRIM = "BUFG" *) 
  BUFGCE #(
    .CE_TYPE("ASYNC"),
    .SIM_DEVICE("ULTRASCALE_PLUS")) 
    bg_px
       (.CE(1'b1),
        .I(px_pllmmcm),
        .O(px_clk));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* XILINX_LEGACY_PRIM = "BUFG" *) 
  BUFGCE #(
    .CE_TYPE("ASYNC"),
    .SIM_DEVICE("ULTRASCALE_PLUS")) 
    bg_txdiv2
       (.CE(1'b1),
        .I(tx_pllmmcm_div2),
        .O(tx_clkdiv2));
  (* BOX_TYPE = "PRIMITIVE" *) 
  BUFGCE_DIV #(
    .BUFGCE_DIVIDE(2),
    .CE_TYPE("SYNC"),
    .HARDSYNC_CLR("FALSE"),
    .IS_CE_INVERTED(1'b0),
    .IS_CLR_INVERTED(1'b0),
    .IS_I_INVERTED(1'b0),
    .SIM_DEVICE("ULTRASCALE"),
    .STARTUP_SYNC("FALSE")) 
    bg_txdiv4
       (.CE(1'b1),
        .CLR(1'b0),
        .I(tx_pllmmcm_div2),
        .O(tx_clkdiv4));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* XILINX_LEGACY_PRIM = "MMCME3_BASE" *) 
  MMCME4_ADV #(
    .BANDWIDTH("OPTIMIZED"),
    .CLKFBOUT_MULT_F(14.000000),
    .CLKFBOUT_PHASE(0.000000),
    .CLKFBOUT_USE_FINE_PS("FALSE"),
    .CLKIN1_PERIOD(15.625000),
    .CLKIN2_PERIOD(10.000000),
    .CLKOUT0_DIVIDE_F(4.000000),
    .CLKOUT0_DUTY_CYCLE(0.500000),
    .CLKOUT0_PHASE(0.000000),
    .CLKOUT0_USE_FINE_PS("FALSE"),
    .CLKOUT1_DIVIDE(1),
    .CLKOUT1_DUTY_CYCLE(0.500000),
    .CLKOUT1_PHASE(0.000000),
    .CLKOUT1_USE_FINE_PS("FALSE"),
    .CLKOUT2_DIVIDE(1),
    .CLKOUT2_DUTY_CYCLE(0.500000),
    .CLKOUT2_PHASE(0.000000),
    .CLKOUT2_USE_FINE_PS("FALSE"),
    .CLKOUT3_DIVIDE(1),
    .CLKOUT3_DUTY_CYCLE(0.500000),
    .CLKOUT3_PHASE(0.000000),
    .CLKOUT3_USE_FINE_PS("FALSE"),
    .CLKOUT4_CASCADE("FALSE"),
    .CLKOUT4_DIVIDE(1),
    .CLKOUT4_DUTY_CYCLE(0.500000),
    .CLKOUT4_PHASE(0.000000),
    .CLKOUT4_USE_FINE_PS("FALSE"),
    .CLKOUT5_DIVIDE(1),
    .CLKOUT5_DUTY_CYCLE(0.500000),
    .CLKOUT5_PHASE(0.000000),
    .CLKOUT5_USE_FINE_PS("FALSE"),
    .CLKOUT6_DIVIDE(1),
    .CLKOUT6_DUTY_CYCLE(0.500000),
    .CLKOUT6_PHASE(0.000000),
    .CLKOUT6_USE_FINE_PS("FALSE"),
    .COMPENSATION("ZHOLD"),
    .DIVCLK_DIVIDE(1),
    .IS_CLKFBIN_INVERTED(1'b0),
    .IS_CLKIN1_INVERTED(1'b0),
    .IS_PWRDWN_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .REF_JITTER1(0.100000),
    .REF_JITTER2(0.010000),
    .SS_EN("FALSE"),
    .SS_MODE("CENTER_HIGH"),
    .SS_MOD_PERIOD(10000),
    .STARTUP_WAIT("FALSE")) 
    tx_mmcm
       (.CDDCDONE(NLW_tx_mmcm_CDDCDONE_UNCONNECTED),
        .CDDCREQ(1'b0),
        .CLKFBIN(px_clk),
        .CLKFBOUT(px_pllmmcm),
        .CLKFBOUTB(NLW_tx_mmcm_CLKFBOUTB_UNCONNECTED),
        .CLKFBSTOPPED(NLW_tx_mmcm_CLKFBSTOPPED_UNCONNECTED),
        .CLKIN1(TX_CLK),
        .CLKIN2(1'b0),
        .CLKINSEL(1'b1),
        .CLKINSTOPPED(NLW_tx_mmcm_CLKINSTOPPED_UNCONNECTED),
        .CLKOUT0(tx_pllmmcm_div2),
        .CLKOUT0B(NLW_tx_mmcm_CLKOUT0B_UNCONNECTED),
        .CLKOUT1(NLW_tx_mmcm_CLKOUT1_UNCONNECTED),
        .CLKOUT1B(NLW_tx_mmcm_CLKOUT1B_UNCONNECTED),
        .CLKOUT2(NLW_tx_mmcm_CLKOUT2_UNCONNECTED),
        .CLKOUT2B(NLW_tx_mmcm_CLKOUT2B_UNCONNECTED),
        .CLKOUT3(NLW_tx_mmcm_CLKOUT3_UNCONNECTED),
        .CLKOUT3B(NLW_tx_mmcm_CLKOUT3B_UNCONNECTED),
        .CLKOUT4(NLW_tx_mmcm_CLKOUT4_UNCONNECTED),
        .CLKOUT5(NLW_tx_mmcm_CLKOUT5_UNCONNECTED),
        .CLKOUT6(NLW_tx_mmcm_CLKOUT6_UNCONNECTED),
        .DADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DCLK(1'b0),
        .DEN(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DO(NLW_tx_mmcm_DO_UNCONNECTED[15:0]),
        .DRDY(NLW_tx_mmcm_DRDY_UNCONNECTED),
        .DWE(1'b0),
        .LOCKED(cmt_locked),
        .PSCLK(1'b0),
        .PSDONE(NLW_tx_mmcm_PSDONE_UNCONNECTED),
        .PSEN(1'b0),
        .PSINCDEC(1'b0),
        .PWRDWN(1'b0),
        .RST(RST));
endmodule

(* ORIG_REF_NAME = "tx_piso_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_piso_7to1
   (out,
    CA_X_DAT_P,
    CA_X_DAT_N,
    SR,
    px_clk,
    \tx_data[3]_i_3_0 ,
    Q,
    \rd_last_reg[1]_0 ,
    \rd_last_reg[2]_0 ,
    \rd_last_reg[3]_0 ,
    \rd_last_reg[4]_0 ,
    \rd_last_reg[5]_0 ,
    D0,
    tx_clkdiv2,
    tx_clkdiv4,
    RST0,
    \tx_data_reg[0]_0 );
  output [3:0]out;
  output [0:0]CA_X_DAT_P;
  output [0:0]CA_X_DAT_N;
  output [0:0]SR;
  input px_clk;
  input \tx_data[3]_i_3_0 ;
  input [0:0]Q;
  input \rd_last_reg[1]_0 ;
  input \rd_last_reg[2]_0 ;
  input \rd_last_reg[3]_0 ;
  input \rd_last_reg[4]_0 ;
  input \rd_last_reg[5]_0 ;
  input D0;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input RST0;
  input [0:0]\tx_data_reg[0]_0 ;

  wire [0:0]CA_X_DAT_N;
  wire [0:0]CA_X_DAT_P;
  wire D0;
  wire [0:0]Q;
  wire RST0;
  wire [0:0]SR;
  wire oserdes_out;
  wire [3:0]out;
  wire [3:0]p_0_in;
  wire [3:0]p_0_in__4;
  wire px_clk;
  wire rd_addr;
  wire [3:0]rd_addr_reg;
  wire [6:0]rd_curr;
  wire [6:1]rd_last;
  wire \rd_last_reg[1]_0 ;
  wire \rd_last_reg[2]_0 ;
  wire \rd_last_reg[3]_0 ;
  wire \rd_last_reg[4]_0 ;
  wire \rd_last_reg[5]_0 ;
  wire rd_state;
  wire [2:1]rd_state__0;
  wire [2:0]rd_state__1;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire [3:0]tx_data;
  wire \tx_data[0]_i_2_n_0 ;
  wire \tx_data[0]_i_3_n_0 ;
  wire \tx_data[1]_i_2_n_0 ;
  wire \tx_data[1]_i_3_n_0 ;
  wire \tx_data[2]_i_2_n_0 ;
  wire \tx_data[2]_i_3_n_0 ;
  wire \tx_data[3]_i_1_n_0 ;
  wire \tx_data[3]_i_3_0 ;
  wire \tx_data[3]_i_3_n_0 ;
  wire \tx_data[3]_i_4_n_0 ;
  wire [0:0]\tx_data_reg[0]_0 ;
  wire \tx_data_reg_n_0_[0] ;
  wire \tx_data_reg_n_0_[1] ;
  wire \tx_data_reg_n_0_[2] ;
  wire \tx_data_reg_n_0_[3] ;
  wire \NLW_bit[0].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[1].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[2].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[3].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[4].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[5].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[6].mem_SPO_UNCONNECTED ;
  wire NLW_oserdes_cm_T_OUT_UNCONNECTED;

  LUT3 #(
    .INIT(8'h8F)) 
    \FSM_sequential_rd_state[0]_inv_i_1 
       (.I0(rd_state__0[1]),
        .I1(rd_state__0[2]),
        .I2(rd_addr),
        .O(rd_state__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \FSM_sequential_rd_state[1]_i_1 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_rd_state[2]_i_1 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .O(rd_state));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rd_state[2]_i_2 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[2]));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  (* inverted = "yes" *) 
  FDSE \FSM_sequential_rd_state_reg[0]_inv 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[0]),
        .Q(rd_addr),
        .S(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[1]),
        .Q(rd_state__0[1]),
        .R(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[2]),
        .Q(rd_state__0[2]),
        .R(RST0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[0].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\tx_data[3]_i_3_0 ),
        .DPO(rd_curr[0]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[0].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[1].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[1]_0 ),
        .DPO(rd_curr[1]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[1].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[2].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[2]_0 ),
        .DPO(rd_curr[2]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[2].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[3].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[3]_0 ),
        .DPO(rd_curr[3]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[3].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[4].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[4]_0 ),
        .DPO(rd_curr[4]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[4].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[5].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[5]_0 ),
        .DPO(rd_curr[5]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[5].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[6].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(D0),
        .DPO(rd_curr[6]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[6].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    io_clk_out
       (.I(oserdes_out),
        .O(CA_X_DAT_P),
        .OB(CA_X_DAT_N));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE3 #(
    .DATA_WIDTH(4),
    .INIT(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .ODDR_MODE("FALSE"),
    .OSERDES_D_BYPASS("FALSE"),
    .OSERDES_T_BYPASS("FALSE"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .SIM_VERSION(2.000000)) 
    oserdes_cm
       (.CLK(tx_clkdiv2),
        .CLKDIV(tx_clkdiv4),
        .D({1'b0,1'b0,1'b0,1'b0,\tx_data_reg_n_0_[3] ,\tx_data_reg_n_0_[2] ,\tx_data_reg_n_0_[1] ,\tx_data_reg_n_0_[0] }),
        .OQ(oserdes_out),
        .RST(RST0),
        .T(1'b0),
        .T_OUT(NLW_oserdes_cm_T_OUT_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_addr[0]_i_1 
       (.I0(rd_addr_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_addr[1]_i_1__3 
       (.I0(rd_addr_reg[1]),
        .I1(rd_addr_reg[0]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_addr[2]_i_1 
       (.I0(rd_addr_reg[2]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_addr[3]_i_1 
       (.I0(rd_addr_reg[3]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .I3(rd_addr_reg[2]),
        .O(p_0_in[3]));
  FDRE \rd_addr_reg[0] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in[0]),
        .Q(rd_addr_reg[0]),
        .R(RST0));
  FDRE \rd_addr_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in[1]),
        .Q(rd_addr_reg[1]),
        .R(RST0));
  FDRE \rd_addr_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in[2]),
        .Q(rd_addr_reg[2]),
        .R(RST0));
  FDRE \rd_addr_reg[3] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in[3]),
        .Q(rd_addr_reg[3]),
        .R(RST0));
  FDRE \rd_last_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[1]),
        .Q(rd_last[1]),
        .R(1'b0));
  FDRE \rd_last_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[2]),
        .Q(rd_last[2]),
        .R(1'b0));
  FDRE \rd_last_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[3]),
        .Q(rd_last[3]),
        .R(1'b0));
  FDRE \rd_last_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[4]),
        .Q(rd_last[4]),
        .R(1'b0));
  FDRE \rd_last_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[5]),
        .Q(rd_last[5]),
        .R(1'b0));
  FDRE \rd_last_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[6]),
        .Q(rd_last[6]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[0]_i_2 
       (.I0(rd_last[5]),
        .I1(rd_last[1]),
        .I2(rd_state__0[1]),
        .I3(rd_last[4]),
        .I4(rd_addr),
        .I5(rd_curr[0]),
        .O(\tx_data[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[0]_i_3 
       (.I0(rd_last[3]),
        .I1(rd_state__0[1]),
        .I2(rd_last[6]),
        .I3(rd_addr),
        .I4(rd_last[2]),
        .O(\tx_data[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[1]_i_2 
       (.I0(rd_last[6]),
        .I1(rd_last[2]),
        .I2(rd_state__0[1]),
        .I3(rd_last[5]),
        .I4(rd_addr),
        .I5(rd_curr[1]),
        .O(\tx_data[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[1]_i_3 
       (.I0(rd_last[4]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[0]),
        .I3(rd_addr),
        .I4(rd_last[3]),
        .O(\tx_data[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[2]_i_2 
       (.I0(rd_curr[0]),
        .I1(rd_last[3]),
        .I2(rd_state__0[1]),
        .I3(rd_last[6]),
        .I4(rd_addr),
        .I5(rd_curr[2]),
        .O(\tx_data[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[2]_i_3 
       (.I0(rd_last[5]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[1]),
        .I3(rd_addr),
        .I4(rd_last[4]),
        .O(\tx_data[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hDF00)) 
    \tx_data[3]_i_1 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .I3(\tx_data_reg[0]_0 ),
        .O(\tx_data[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[3]_i_3 
       (.I0(rd_curr[1]),
        .I1(rd_last[4]),
        .I2(rd_state__0[1]),
        .I3(rd_curr[0]),
        .I4(rd_addr),
        .I5(rd_curr[3]),
        .O(\tx_data[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[3]_i_4 
       (.I0(rd_last[6]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[2]),
        .I3(rd_addr),
        .I4(rd_last[5]),
        .O(\tx_data[3]_i_4_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1_n_0 ),
        .D(tx_data[0]),
        .Q(\tx_data_reg_n_0_[0] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[0]_i_1 
       (.I0(\tx_data[0]_i_2_n_0 ),
        .I1(\tx_data[0]_i_3_n_0 ),
        .O(tx_data[0]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[1] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1_n_0 ),
        .D(tx_data[1]),
        .Q(\tx_data_reg_n_0_[1] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[1]_i_1 
       (.I0(\tx_data[1]_i_2_n_0 ),
        .I1(\tx_data[1]_i_3_n_0 ),
        .O(tx_data[1]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[2] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1_n_0 ),
        .D(tx_data[2]),
        .Q(\tx_data_reg_n_0_[2] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[2]_i_1 
       (.I0(\tx_data[2]_i_2_n_0 ),
        .I1(\tx_data[2]_i_3_n_0 ),
        .O(tx_data[2]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[3] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1_n_0 ),
        .D(tx_data[3]),
        .Q(\tx_data_reg_n_0_[3] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[3]_i_2 
       (.I0(\tx_data[3]_i_3_n_0 ),
        .I1(\tx_data[3]_i_4_n_0 ),
        .O(tx_data[3]),
        .S(rd_state__0[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \tx_enable_sync[7]_i_1 
       (.I0(Q),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_addr[0]_i_1 
       (.I0(out[0]),
        .O(p_0_in__4[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_addr[1]_i_1 
       (.I0(out[0]),
        .I1(out[1]),
        .O(p_0_in__4[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_addr[2]_i_1 
       (.I0(out[0]),
        .I1(out[1]),
        .I2(out[2]),
        .O(p_0_in__4[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \wr_addr[3]_i_1 
       (.I0(out[1]),
        .I1(out[0]),
        .I2(out[2]),
        .I3(out[3]),
        .O(p_0_in__4[3]));
  FDRE \wr_addr_reg[0] 
       (.C(px_clk),
        .CE(1'b1),
        .D(p_0_in__4[0]),
        .Q(out[0]),
        .R(SR));
  FDRE \wr_addr_reg[1] 
       (.C(px_clk),
        .CE(1'b1),
        .D(p_0_in__4[1]),
        .Q(out[1]),
        .R(SR));
  FDRE \wr_addr_reg[2] 
       (.C(px_clk),
        .CE(1'b1),
        .D(p_0_in__4[2]),
        .Q(out[2]),
        .R(SR));
  FDRE \wr_addr_reg[3] 
       (.C(px_clk),
        .CE(1'b1),
        .D(p_0_in__4[3]),
        .Q(out[3]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "tx_piso_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_0
   (CA_X_DAT_P,
    CA_X_DAT_N,
    px_clk,
    Q,
    out,
    \rd_last_reg[2]_0 ,
    \rd_last_reg[3]_0 ,
    \rd_last_reg[4]_0 ,
    \rd_last_reg[5]_0 ,
    D0_0,
    tx_clkdiv2,
    tx_clkdiv4,
    RST0,
    \tx_data_reg[0]_0 );
  output [0:0]CA_X_DAT_P;
  output [0:0]CA_X_DAT_N;
  input px_clk;
  input [0:0]Q;
  input [3:0]out;
  input \rd_last_reg[2]_0 ;
  input \rd_last_reg[3]_0 ;
  input \rd_last_reg[4]_0 ;
  input \rd_last_reg[5]_0 ;
  input D0_0;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input RST0;
  input [0:0]\tx_data_reg[0]_0 ;

  wire [0:0]CA_X_DAT_N;
  wire [0:0]CA_X_DAT_P;
  wire D0_0;
  wire [0:0]Q;
  wire RST0;
  wire oserdes_out;
  wire [3:0]out;
  wire [3:0]p_0_in__0;
  wire px_clk;
  wire rd_addr;
  wire [3:0]rd_addr_reg;
  wire [6:0]rd_curr;
  wire [6:1]rd_last;
  wire \rd_last_reg[2]_0 ;
  wire \rd_last_reg[3]_0 ;
  wire \rd_last_reg[4]_0 ;
  wire \rd_last_reg[5]_0 ;
  wire rd_state;
  wire [2:1]rd_state__0;
  wire [2:0]rd_state__1;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire [3:0]tx_data;
  wire \tx_data[0]_i_2__0_n_0 ;
  wire \tx_data[0]_i_3__0_n_0 ;
  wire \tx_data[1]_i_2__0_n_0 ;
  wire \tx_data[1]_i_3__0_n_0 ;
  wire \tx_data[2]_i_2__0_n_0 ;
  wire \tx_data[2]_i_3__0_n_0 ;
  wire \tx_data[3]_i_1__0_n_0 ;
  wire \tx_data[3]_i_3__0_n_0 ;
  wire \tx_data[3]_i_4__0_n_0 ;
  wire [0:0]\tx_data_reg[0]_0 ;
  wire \tx_data_reg_n_0_[0] ;
  wire \tx_data_reg_n_0_[1] ;
  wire \tx_data_reg_n_0_[2] ;
  wire \tx_data_reg_n_0_[3] ;
  wire \NLW_bit[0].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[1].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[2].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[3].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[4].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[5].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[6].mem_SPO_UNCONNECTED ;
  wire NLW_oserdes_cm_T_OUT_UNCONNECTED;

  LUT3 #(
    .INIT(8'h8F)) 
    \FSM_sequential_rd_state[0]_inv_i_1__0 
       (.I0(rd_state__0[1]),
        .I1(rd_state__0[2]),
        .I2(rd_addr),
        .O(rd_state__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \FSM_sequential_rd_state[1]_i_1__0 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_rd_state[2]_i_1__0 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .O(rd_state));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rd_state[2]_i_2__0 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[2]));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  (* inverted = "yes" *) 
  FDSE \FSM_sequential_rd_state_reg[0]_inv 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[0]),
        .Q(rd_addr),
        .S(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[1]),
        .Q(rd_state__0[1]),
        .R(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[2]),
        .Q(rd_state__0[2]),
        .R(RST0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[0].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[0]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[0].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[1].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[1]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[1].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[2].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[2]_0 ),
        .DPO(rd_curr[2]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[2].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[3].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[3]_0 ),
        .DPO(rd_curr[3]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[3].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[4].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[4]_0 ),
        .DPO(rd_curr[4]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[4].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[5].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[5]_0 ),
        .DPO(rd_curr[5]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[5].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[6].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(D0_0),
        .DPO(rd_curr[6]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[6].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    io_clk_out
       (.I(oserdes_out),
        .O(CA_X_DAT_P),
        .OB(CA_X_DAT_N));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE3 #(
    .DATA_WIDTH(4),
    .INIT(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .ODDR_MODE("FALSE"),
    .OSERDES_D_BYPASS("FALSE"),
    .OSERDES_T_BYPASS("FALSE"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .SIM_VERSION(2.000000)) 
    oserdes_cm
       (.CLK(tx_clkdiv2),
        .CLKDIV(tx_clkdiv4),
        .D({1'b0,1'b0,1'b0,1'b0,\tx_data_reg_n_0_[3] ,\tx_data_reg_n_0_[2] ,\tx_data_reg_n_0_[1] ,\tx_data_reg_n_0_[0] }),
        .OQ(oserdes_out),
        .RST(RST0),
        .T(1'b0),
        .T_OUT(NLW_oserdes_cm_T_OUT_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_addr[0]_i_1__0 
       (.I0(rd_addr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_addr[1]_i_1__2 
       (.I0(rd_addr_reg[1]),
        .I1(rd_addr_reg[0]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_addr[2]_i_1__0 
       (.I0(rd_addr_reg[2]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_addr[3]_i_1__0 
       (.I0(rd_addr_reg[3]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .I3(rd_addr_reg[2]),
        .O(p_0_in__0[3]));
  FDRE \rd_addr_reg[0] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__0[0]),
        .Q(rd_addr_reg[0]),
        .R(RST0));
  FDRE \rd_addr_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__0[1]),
        .Q(rd_addr_reg[1]),
        .R(RST0));
  FDRE \rd_addr_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__0[2]),
        .Q(rd_addr_reg[2]),
        .R(RST0));
  FDRE \rd_addr_reg[3] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__0[3]),
        .Q(rd_addr_reg[3]),
        .R(RST0));
  FDRE \rd_last_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[1]),
        .Q(rd_last[1]),
        .R(1'b0));
  FDRE \rd_last_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[2]),
        .Q(rd_last[2]),
        .R(1'b0));
  FDRE \rd_last_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[3]),
        .Q(rd_last[3]),
        .R(1'b0));
  FDRE \rd_last_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[4]),
        .Q(rd_last[4]),
        .R(1'b0));
  FDRE \rd_last_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[5]),
        .Q(rd_last[5]),
        .R(1'b0));
  FDRE \rd_last_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[6]),
        .Q(rd_last[6]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[0]_i_2__0 
       (.I0(rd_last[5]),
        .I1(rd_last[1]),
        .I2(rd_state__0[1]),
        .I3(rd_last[4]),
        .I4(rd_addr),
        .I5(rd_curr[0]),
        .O(\tx_data[0]_i_2__0_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[0]_i_3__0 
       (.I0(rd_last[3]),
        .I1(rd_state__0[1]),
        .I2(rd_last[6]),
        .I3(rd_addr),
        .I4(rd_last[2]),
        .O(\tx_data[0]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[1]_i_2__0 
       (.I0(rd_last[6]),
        .I1(rd_last[2]),
        .I2(rd_state__0[1]),
        .I3(rd_last[5]),
        .I4(rd_addr),
        .I5(rd_curr[1]),
        .O(\tx_data[1]_i_2__0_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[1]_i_3__0 
       (.I0(rd_last[4]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[0]),
        .I3(rd_addr),
        .I4(rd_last[3]),
        .O(\tx_data[1]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[2]_i_2__0 
       (.I0(rd_curr[0]),
        .I1(rd_last[3]),
        .I2(rd_state__0[1]),
        .I3(rd_last[6]),
        .I4(rd_addr),
        .I5(rd_curr[2]),
        .O(\tx_data[2]_i_2__0_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[2]_i_3__0 
       (.I0(rd_last[5]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[1]),
        .I3(rd_addr),
        .I4(rd_last[4]),
        .O(\tx_data[2]_i_3__0_n_0 ));
  LUT4 #(
    .INIT(16'hDF00)) 
    \tx_data[3]_i_1__0 
       (.I0(rd_state__0[2]),
        .I1(rd_addr),
        .I2(rd_state__0[1]),
        .I3(\tx_data_reg[0]_0 ),
        .O(\tx_data[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[3]_i_3__0 
       (.I0(rd_curr[1]),
        .I1(rd_last[4]),
        .I2(rd_state__0[1]),
        .I3(rd_curr[0]),
        .I4(rd_addr),
        .I5(rd_curr[3]),
        .O(\tx_data[3]_i_3__0_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[3]_i_4__0 
       (.I0(rd_last[6]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[2]),
        .I3(rd_addr),
        .I4(rd_last[5]),
        .O(\tx_data[3]_i_4__0_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__0_n_0 ),
        .D(tx_data[0]),
        .Q(\tx_data_reg_n_0_[0] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[0]_i_1__0 
       (.I0(\tx_data[0]_i_2__0_n_0 ),
        .I1(\tx_data[0]_i_3__0_n_0 ),
        .O(tx_data[0]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[1] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__0_n_0 ),
        .D(tx_data[1]),
        .Q(\tx_data_reg_n_0_[1] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[1]_i_1__0 
       (.I0(\tx_data[1]_i_2__0_n_0 ),
        .I1(\tx_data[1]_i_3__0_n_0 ),
        .O(tx_data[1]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[2] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__0_n_0 ),
        .D(tx_data[2]),
        .Q(\tx_data_reg_n_0_[2] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[2]_i_1__0 
       (.I0(\tx_data[2]_i_2__0_n_0 ),
        .I1(\tx_data[2]_i_3__0_n_0 ),
        .O(tx_data[2]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[3] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__0_n_0 ),
        .D(tx_data[3]),
        .Q(\tx_data_reg_n_0_[3] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[3]_i_2__0 
       (.I0(\tx_data[3]_i_3__0_n_0 ),
        .I1(\tx_data[3]_i_4__0_n_0 ),
        .O(tx_data[3]),
        .S(rd_state__0[2]));
endmodule

(* ORIG_REF_NAME = "tx_piso_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_1
   (CA_X_DAT_P,
    CA_X_DAT_N,
    px_clk,
    \rd_last_reg[2]_0 ,
    Q,
    out,
    \rd_last_reg[1]_0 ,
    tx_clkdiv2,
    tx_clkdiv4,
    RST0,
    \tx_data_reg[0]_0 );
  output [0:0]CA_X_DAT_P;
  output [0:0]CA_X_DAT_N;
  input px_clk;
  input \rd_last_reg[2]_0 ;
  input [0:0]Q;
  input [3:0]out;
  input \rd_last_reg[1]_0 ;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input RST0;
  input [0:0]\tx_data_reg[0]_0 ;

  wire [0:0]CA_X_DAT_N;
  wire [0:0]CA_X_DAT_P;
  wire [0:0]Q;
  wire RST0;
  wire oserdes_out;
  wire [3:0]out;
  wire [3:0]p_0_in__1;
  wire px_clk;
  wire rd_addr;
  wire [3:0]rd_addr_reg;
  wire [6:0]rd_curr;
  wire [6:1]rd_last;
  wire \rd_last_reg[1]_0 ;
  wire \rd_last_reg[2]_0 ;
  wire rd_state;
  wire [2:1]rd_state__0;
  wire [2:0]rd_state__1;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire [3:0]tx_data;
  wire \tx_data[0]_i_2__1_n_0 ;
  wire \tx_data[0]_i_3__1_n_0 ;
  wire \tx_data[1]_i_2__1_n_0 ;
  wire \tx_data[1]_i_3__1_n_0 ;
  wire \tx_data[2]_i_2__1_n_0 ;
  wire \tx_data[2]_i_3__1_n_0 ;
  wire \tx_data[3]_i_1__1_n_0 ;
  wire \tx_data[3]_i_3__1_n_0 ;
  wire \tx_data[3]_i_4__1_n_0 ;
  wire [0:0]\tx_data_reg[0]_0 ;
  wire \tx_data_reg_n_0_[0] ;
  wire \tx_data_reg_n_0_[1] ;
  wire \tx_data_reg_n_0_[2] ;
  wire \tx_data_reg_n_0_[3] ;
  wire \NLW_bit[0].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[1].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[2].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[3].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[4].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[5].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[6].mem_SPO_UNCONNECTED ;
  wire NLW_oserdes_cm_T_OUT_UNCONNECTED;

  LUT3 #(
    .INIT(8'h8F)) 
    \FSM_sequential_rd_state[0]_inv_i_1__1 
       (.I0(rd_state__0[1]),
        .I1(rd_state__0[2]),
        .I2(rd_addr),
        .O(rd_state__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \FSM_sequential_rd_state[1]_i_1__1 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_rd_state[2]_i_1__1 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .O(rd_state));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rd_state[2]_i_2__1 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[2]));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  (* inverted = "yes" *) 
  FDSE \FSM_sequential_rd_state_reg[0]_inv 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[0]),
        .Q(rd_addr),
        .S(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[1]),
        .Q(rd_state__0[1]),
        .R(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[2]),
        .Q(rd_state__0[2]),
        .R(RST0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[0].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[2]_0 ),
        .DPO(rd_curr[0]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[0].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[1].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[1]_0 ),
        .DPO(rd_curr[1]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[1].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[2].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[2]_0 ),
        .DPO(rd_curr[2]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[2].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[3].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[3]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[3].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[4].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[4]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[4].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[5].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[5]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[5].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[6].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[6]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[6].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    io_clk_out
       (.I(oserdes_out),
        .O(CA_X_DAT_P),
        .OB(CA_X_DAT_N));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE3 #(
    .DATA_WIDTH(4),
    .INIT(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .ODDR_MODE("FALSE"),
    .OSERDES_D_BYPASS("FALSE"),
    .OSERDES_T_BYPASS("FALSE"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .SIM_VERSION(2.000000)) 
    oserdes_cm
       (.CLK(tx_clkdiv2),
        .CLKDIV(tx_clkdiv4),
        .D({1'b0,1'b0,1'b0,1'b0,\tx_data_reg_n_0_[3] ,\tx_data_reg_n_0_[2] ,\tx_data_reg_n_0_[1] ,\tx_data_reg_n_0_[0] }),
        .OQ(oserdes_out),
        .RST(RST0),
        .T(1'b0),
        .T_OUT(NLW_oserdes_cm_T_OUT_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_addr[0]_i_1__1 
       (.I0(rd_addr_reg[0]),
        .O(p_0_in__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_addr[1]_i_1__1 
       (.I0(rd_addr_reg[1]),
        .I1(rd_addr_reg[0]),
        .O(p_0_in__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_addr[2]_i_1__1 
       (.I0(rd_addr_reg[2]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .O(p_0_in__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_addr[3]_i_1__1 
       (.I0(rd_addr_reg[3]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .I3(rd_addr_reg[2]),
        .O(p_0_in__1[3]));
  FDRE \rd_addr_reg[0] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__1[0]),
        .Q(rd_addr_reg[0]),
        .R(RST0));
  FDRE \rd_addr_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__1[1]),
        .Q(rd_addr_reg[1]),
        .R(RST0));
  FDRE \rd_addr_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__1[2]),
        .Q(rd_addr_reg[2]),
        .R(RST0));
  FDRE \rd_addr_reg[3] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__1[3]),
        .Q(rd_addr_reg[3]),
        .R(RST0));
  FDRE \rd_last_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[1]),
        .Q(rd_last[1]),
        .R(1'b0));
  FDRE \rd_last_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[2]),
        .Q(rd_last[2]),
        .R(1'b0));
  FDRE \rd_last_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[3]),
        .Q(rd_last[3]),
        .R(1'b0));
  FDRE \rd_last_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[4]),
        .Q(rd_last[4]),
        .R(1'b0));
  FDRE \rd_last_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[5]),
        .Q(rd_last[5]),
        .R(1'b0));
  FDRE \rd_last_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[6]),
        .Q(rd_last[6]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[0]_i_2__1 
       (.I0(rd_last[5]),
        .I1(rd_last[1]),
        .I2(rd_state__0[1]),
        .I3(rd_last[4]),
        .I4(rd_addr),
        .I5(rd_curr[0]),
        .O(\tx_data[0]_i_2__1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[0]_i_3__1 
       (.I0(rd_last[3]),
        .I1(rd_state__0[1]),
        .I2(rd_last[6]),
        .I3(rd_addr),
        .I4(rd_last[2]),
        .O(\tx_data[0]_i_3__1_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[1]_i_2__1 
       (.I0(rd_last[6]),
        .I1(rd_last[2]),
        .I2(rd_state__0[1]),
        .I3(rd_last[5]),
        .I4(rd_addr),
        .I5(rd_curr[1]),
        .O(\tx_data[1]_i_2__1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[1]_i_3__1 
       (.I0(rd_last[4]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[0]),
        .I3(rd_addr),
        .I4(rd_last[3]),
        .O(\tx_data[1]_i_3__1_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[2]_i_2__1 
       (.I0(rd_curr[0]),
        .I1(rd_last[3]),
        .I2(rd_state__0[1]),
        .I3(rd_last[6]),
        .I4(rd_addr),
        .I5(rd_curr[2]),
        .O(\tx_data[2]_i_2__1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[2]_i_3__1 
       (.I0(rd_last[5]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[1]),
        .I3(rd_addr),
        .I4(rd_last[4]),
        .O(\tx_data[2]_i_3__1_n_0 ));
  LUT4 #(
    .INIT(16'hDF00)) 
    \tx_data[3]_i_1__1 
       (.I0(rd_state__0[2]),
        .I1(rd_addr),
        .I2(rd_state__0[1]),
        .I3(\tx_data_reg[0]_0 ),
        .O(\tx_data[3]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[3]_i_3__1 
       (.I0(rd_curr[1]),
        .I1(rd_last[4]),
        .I2(rd_state__0[1]),
        .I3(rd_curr[0]),
        .I4(rd_addr),
        .I5(rd_curr[3]),
        .O(\tx_data[3]_i_3__1_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[3]_i_4__1 
       (.I0(rd_last[6]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[2]),
        .I3(rd_addr),
        .I4(rd_last[5]),
        .O(\tx_data[3]_i_4__1_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__1_n_0 ),
        .D(tx_data[0]),
        .Q(\tx_data_reg_n_0_[0] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[0]_i_1__1 
       (.I0(\tx_data[0]_i_2__1_n_0 ),
        .I1(\tx_data[0]_i_3__1_n_0 ),
        .O(tx_data[0]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[1] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__1_n_0 ),
        .D(tx_data[1]),
        .Q(\tx_data_reg_n_0_[1] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[1]_i_1__1 
       (.I0(\tx_data[1]_i_2__1_n_0 ),
        .I1(\tx_data[1]_i_3__1_n_0 ),
        .O(tx_data[1]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[2] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__1_n_0 ),
        .D(tx_data[2]),
        .Q(\tx_data_reg_n_0_[2] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[2]_i_1__1 
       (.I0(\tx_data[2]_i_2__1_n_0 ),
        .I1(\tx_data[2]_i_3__1_n_0 ),
        .O(tx_data[2]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[3] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__1_n_0 ),
        .D(tx_data[3]),
        .Q(\tx_data_reg_n_0_[3] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[3]_i_2__1 
       (.I0(\tx_data[3]_i_3__1_n_0 ),
        .I1(\tx_data[3]_i_4__1_n_0 ),
        .O(tx_data[3]),
        .S(rd_state__0[2]));
endmodule

(* ORIG_REF_NAME = "tx_piso_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_piso_7to1_2
   (CA_X_DAT_P,
    CA_X_DAT_N,
    px_clk,
    Q,
    out,
    \rd_last_reg[3]_0 ,
    \rd_last_reg[4]_0 ,
    \rd_last_reg[5]_0 ,
    D0_1,
    tx_clkdiv2,
    tx_clkdiv4,
    RST0,
    \tx_data_reg[0]_0 );
  output [0:0]CA_X_DAT_P;
  output [0:0]CA_X_DAT_N;
  input px_clk;
  input [0:0]Q;
  input [3:0]out;
  input \rd_last_reg[3]_0 ;
  input \rd_last_reg[4]_0 ;
  input \rd_last_reg[5]_0 ;
  input D0_1;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input RST0;
  input [0:0]\tx_data_reg[0]_0 ;

  wire [0:0]CA_X_DAT_N;
  wire [0:0]CA_X_DAT_P;
  wire D0_1;
  wire [0:0]Q;
  wire RST0;
  wire oserdes_out;
  wire [3:0]out;
  wire [3:0]p_0_in__2;
  wire px_clk;
  wire rd_addr;
  wire [3:0]rd_addr_reg;
  wire [6:0]rd_curr;
  wire [6:1]rd_last;
  wire \rd_last_reg[3]_0 ;
  wire \rd_last_reg[4]_0 ;
  wire \rd_last_reg[5]_0 ;
  wire rd_state;
  wire [2:1]rd_state__0;
  wire [2:0]rd_state__1;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire [3:0]tx_data;
  wire \tx_data[0]_i_2__2_n_0 ;
  wire \tx_data[0]_i_3__2_n_0 ;
  wire \tx_data[1]_i_2__2_n_0 ;
  wire \tx_data[1]_i_3__2_n_0 ;
  wire \tx_data[2]_i_2__2_n_0 ;
  wire \tx_data[2]_i_3__2_n_0 ;
  wire \tx_data[3]_i_1__2_n_0 ;
  wire \tx_data[3]_i_3__2_n_0 ;
  wire \tx_data[3]_i_4__2_n_0 ;
  wire [0:0]\tx_data_reg[0]_0 ;
  wire \tx_data_reg_n_0_[0] ;
  wire \tx_data_reg_n_0_[1] ;
  wire \tx_data_reg_n_0_[2] ;
  wire \tx_data_reg_n_0_[3] ;
  wire \NLW_bit[0].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[1].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[2].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[3].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[4].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[5].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[6].mem_SPO_UNCONNECTED ;
  wire NLW_oserdes_cm_T_OUT_UNCONNECTED;

  LUT3 #(
    .INIT(8'h8F)) 
    \FSM_sequential_rd_state[0]_inv_i_1__2 
       (.I0(rd_state__0[1]),
        .I1(rd_state__0[2]),
        .I2(rd_addr),
        .O(rd_state__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \FSM_sequential_rd_state[1]_i_1__2 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_rd_state[2]_i_1__2 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .O(rd_state));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rd_state[2]_i_2__2 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[2]));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  (* inverted = "yes" *) 
  FDSE \FSM_sequential_rd_state_reg[0]_inv 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[0]),
        .Q(rd_addr),
        .S(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[1]),
        .Q(rd_state__0[1]),
        .R(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[2]),
        .Q(rd_state__0[2]),
        .R(RST0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[0].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b0),
        .DPO(rd_curr[0]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[0].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[1].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[1]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[1].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[2].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[2]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[2].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[3].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[3]_0 ),
        .DPO(rd_curr[3]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[3].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[4].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[4]_0 ),
        .DPO(rd_curr[4]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[4].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[5].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(\rd_last_reg[5]_0 ),
        .DPO(rd_curr[5]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[5].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[6].mem 
       (.A0(out[0]),
        .A1(out[1]),
        .A2(out[2]),
        .A3(out[3]),
        .A4(1'b0),
        .D(D0_1),
        .DPO(rd_curr[6]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[6].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    io_clk_out
       (.I(oserdes_out),
        .O(CA_X_DAT_P),
        .OB(CA_X_DAT_N));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE3 #(
    .DATA_WIDTH(4),
    .INIT(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .ODDR_MODE("FALSE"),
    .OSERDES_D_BYPASS("FALSE"),
    .OSERDES_T_BYPASS("FALSE"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .SIM_VERSION(2.000000)) 
    oserdes_cm
       (.CLK(tx_clkdiv2),
        .CLKDIV(tx_clkdiv4),
        .D({1'b0,1'b0,1'b0,1'b0,\tx_data_reg_n_0_[3] ,\tx_data_reg_n_0_[2] ,\tx_data_reg_n_0_[1] ,\tx_data_reg_n_0_[0] }),
        .OQ(oserdes_out),
        .RST(RST0),
        .T(1'b0),
        .T_OUT(NLW_oserdes_cm_T_OUT_UNCONNECTED));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_addr[0]_i_1__2 
       (.I0(rd_addr_reg[0]),
        .O(p_0_in__2[0]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_addr[1]_i_1__0 
       (.I0(rd_addr_reg[1]),
        .I1(rd_addr_reg[0]),
        .O(p_0_in__2[1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_addr[2]_i_1__2 
       (.I0(rd_addr_reg[2]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .O(p_0_in__2[2]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_addr[3]_i_1__2 
       (.I0(rd_addr_reg[3]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .I3(rd_addr_reg[2]),
        .O(p_0_in__2[3]));
  FDRE \rd_addr_reg[0] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__2[0]),
        .Q(rd_addr_reg[0]),
        .R(RST0));
  FDRE \rd_addr_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__2[1]),
        .Q(rd_addr_reg[1]),
        .R(RST0));
  FDRE \rd_addr_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__2[2]),
        .Q(rd_addr_reg[2]),
        .R(RST0));
  FDRE \rd_addr_reg[3] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__2[3]),
        .Q(rd_addr_reg[3]),
        .R(RST0));
  FDRE \rd_last_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[1]),
        .Q(rd_last[1]),
        .R(1'b0));
  FDRE \rd_last_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[2]),
        .Q(rd_last[2]),
        .R(1'b0));
  FDRE \rd_last_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[3]),
        .Q(rd_last[3]),
        .R(1'b0));
  FDRE \rd_last_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[4]),
        .Q(rd_last[4]),
        .R(1'b0));
  FDRE \rd_last_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[5]),
        .Q(rd_last[5]),
        .R(1'b0));
  FDRE \rd_last_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[6]),
        .Q(rd_last[6]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[0]_i_2__2 
       (.I0(rd_last[5]),
        .I1(rd_last[1]),
        .I2(rd_state__0[1]),
        .I3(rd_last[4]),
        .I4(rd_addr),
        .I5(rd_curr[0]),
        .O(\tx_data[0]_i_2__2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[0]_i_3__2 
       (.I0(rd_last[3]),
        .I1(rd_state__0[1]),
        .I2(rd_last[6]),
        .I3(rd_addr),
        .I4(rd_last[2]),
        .O(\tx_data[0]_i_3__2_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[1]_i_2__2 
       (.I0(rd_last[6]),
        .I1(rd_last[2]),
        .I2(rd_state__0[1]),
        .I3(rd_last[5]),
        .I4(rd_addr),
        .I5(rd_curr[1]),
        .O(\tx_data[1]_i_2__2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[1]_i_3__2 
       (.I0(rd_last[4]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[0]),
        .I3(rd_addr),
        .I4(rd_last[3]),
        .O(\tx_data[1]_i_3__2_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[2]_i_2__2 
       (.I0(rd_curr[0]),
        .I1(rd_last[3]),
        .I2(rd_state__0[1]),
        .I3(rd_last[6]),
        .I4(rd_addr),
        .I5(rd_curr[2]),
        .O(\tx_data[2]_i_2__2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[2]_i_3__2 
       (.I0(rd_last[5]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[1]),
        .I3(rd_addr),
        .I4(rd_last[4]),
        .O(\tx_data[2]_i_3__2_n_0 ));
  LUT4 #(
    .INIT(16'hDF00)) 
    \tx_data[3]_i_1__2 
       (.I0(rd_state__0[2]),
        .I1(rd_addr),
        .I2(rd_state__0[1]),
        .I3(\tx_data_reg[0]_0 ),
        .O(\tx_data[3]_i_1__2_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[3]_i_3__2 
       (.I0(rd_curr[1]),
        .I1(rd_last[4]),
        .I2(rd_state__0[1]),
        .I3(rd_curr[0]),
        .I4(rd_addr),
        .I5(rd_curr[3]),
        .O(\tx_data[3]_i_3__2_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[3]_i_4__2 
       (.I0(rd_last[6]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[2]),
        .I3(rd_addr),
        .I4(rd_last[5]),
        .O(\tx_data[3]_i_4__2_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__2_n_0 ),
        .D(tx_data[0]),
        .Q(\tx_data_reg_n_0_[0] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[0]_i_1__2 
       (.I0(\tx_data[0]_i_2__2_n_0 ),
        .I1(\tx_data[0]_i_3__2_n_0 ),
        .O(tx_data[0]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[1] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__2_n_0 ),
        .D(tx_data[1]),
        .Q(\tx_data_reg_n_0_[1] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[1]_i_1__2 
       (.I0(\tx_data[1]_i_2__2_n_0 ),
        .I1(\tx_data[1]_i_3__2_n_0 ),
        .O(tx_data[1]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[2] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__2_n_0 ),
        .D(tx_data[2]),
        .Q(\tx_data_reg_n_0_[2] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[2]_i_1__2 
       (.I0(\tx_data[2]_i_2__2_n_0 ),
        .I1(\tx_data[2]_i_3__2_n_0 ),
        .O(tx_data[2]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[3] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__2_n_0 ),
        .D(tx_data[3]),
        .Q(\tx_data_reg_n_0_[3] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[3]_i_2__2 
       (.I0(\tx_data[3]_i_3__2_n_0 ),
        .I1(\tx_data[3]_i_4__2_n_0 ),
        .O(tx_data[3]),
        .S(rd_state__0[2]));
endmodule

(* ORIG_REF_NAME = "tx_piso_7to1" *) 
module design_1_camlink_tx_wrapper_0_0_tx_piso_7to1__parameterized0
   (RST0,
    CA_X_CLK_P,
    CA_X_CLK_N,
    px_clk,
    Q,
    \rd_last_reg[1]_0 ,
    tx_clkdiv2,
    tx_clkdiv4,
    \tx_data_reg[0]_0 );
  output RST0;
  output CA_X_CLK_P;
  output CA_X_CLK_N;
  input px_clk;
  input [0:0]Q;
  input [3:0]\rd_last_reg[1]_0 ;
  input tx_clkdiv2;
  input tx_clkdiv4;
  input [0:0]\tx_data_reg[0]_0 ;

  wire CA_X_CLK_N;
  wire CA_X_CLK_P;
  wire [0:0]Q;
  wire RST0;
  wire oserdes_out;
  wire [3:0]p_0_in__3;
  wire px_clk;
  wire rd_addr;
  wire [3:0]rd_addr_reg;
  wire [6:0]rd_curr;
  wire [6:1]rd_last;
  wire [3:0]\rd_last_reg[1]_0 ;
  wire rd_state;
  wire [2:1]rd_state__0;
  wire [2:0]rd_state__1;
  wire tx_clkdiv2;
  wire tx_clkdiv4;
  wire [3:0]tx_data;
  wire \tx_data[0]_i_2__3_n_0 ;
  wire \tx_data[0]_i_3__3_n_0 ;
  wire \tx_data[1]_i_2__3_n_0 ;
  wire \tx_data[1]_i_3__3_n_0 ;
  wire \tx_data[2]_i_2__3_n_0 ;
  wire \tx_data[2]_i_3__3_n_0 ;
  wire \tx_data[3]_i_1__3_n_0 ;
  wire \tx_data[3]_i_3__3_n_0 ;
  wire \tx_data[3]_i_4__3_n_0 ;
  wire [0:0]\tx_data_reg[0]_0 ;
  wire \tx_data_reg_n_0_[0] ;
  wire \tx_data_reg_n_0_[1] ;
  wire \tx_data_reg_n_0_[2] ;
  wire \tx_data_reg_n_0_[3] ;
  wire \NLW_bit[0].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[1].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[2].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[3].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[4].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[5].mem_SPO_UNCONNECTED ;
  wire \NLW_bit[6].mem_SPO_UNCONNECTED ;
  wire NLW_oserdes_cm_T_OUT_UNCONNECTED;

  LUT3 #(
    .INIT(8'h8F)) 
    \FSM_sequential_rd_state[0]_inv_i_1__3 
       (.I0(rd_state__0[1]),
        .I1(rd_state__0[2]),
        .I2(rd_addr),
        .O(rd_state__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \FSM_sequential_rd_state[1]_i_1__3 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_rd_state[2]_i_1__3 
       (.I0(rd_state__0[1]),
        .I1(rd_addr),
        .I2(rd_state__0[2]),
        .O(rd_state));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h26)) 
    \FSM_sequential_rd_state[2]_i_2__3 
       (.I0(rd_state__0[2]),
        .I1(rd_state__0[1]),
        .I2(rd_addr),
        .O(rd_state__1[2]));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  (* inverted = "yes" *) 
  FDSE \FSM_sequential_rd_state_reg[0]_inv 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[0]),
        .Q(rd_addr),
        .S(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[1]),
        .Q(rd_state__0[1]),
        .R(RST0));
  (* FSM_ENCODED_STATES = "iSTATE:000,iSTATE0:001,iSTATE1:010,iSTATE2:011,iSTATE3:100,iSTATE4:101,iSTATE5:110," *) 
  FDRE \FSM_sequential_rd_state_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_state),
        .D(rd_state__1[2]),
        .Q(rd_state__0[2]),
        .R(RST0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[0].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b0),
        .DPO(rd_curr[0]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[0].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[1].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b0),
        .DPO(rd_curr[1]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[1].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[2].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[2]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[2].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[3].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[3]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[3].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[4].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b1),
        .DPO(rd_curr[4]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[4].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[5].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b0),
        .DPO(rd_curr[5]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[5].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  RAM32X1D #(
    .INIT(32'h00000000),
    .IS_WCLK_INVERTED(1'b0)) 
    \bit[6].mem 
       (.A0(\rd_last_reg[1]_0 [0]),
        .A1(\rd_last_reg[1]_0 [1]),
        .A2(\rd_last_reg[1]_0 [2]),
        .A3(\rd_last_reg[1]_0 [3]),
        .A4(1'b0),
        .D(1'b0),
        .DPO(rd_curr[6]),
        .DPRA0(rd_addr_reg[0]),
        .DPRA1(rd_addr_reg[1]),
        .DPRA2(rd_addr_reg[2]),
        .DPRA3(rd_addr_reg[3]),
        .DPRA4(1'b0),
        .SPO(\NLW_bit[6].mem_SPO_UNCONNECTED ),
        .WCLK(px_clk),
        .WE(Q));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* CAPACITANCE = "DONT_CARE" *) 
  (* XILINX_LEGACY_PRIM = "OBUFDS" *) 
  OBUFDS #(
    .IOSTANDARD("DEFAULT")) 
    io_clk_out
       (.I(oserdes_out),
        .O(CA_X_CLK_P),
        .OB(CA_X_CLK_N));
  (* BOX_TYPE = "PRIMITIVE" *) 
  OSERDESE3 #(
    .DATA_WIDTH(4),
    .INIT(1'b0),
    .IS_CLKDIV_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_RST_INVERTED(1'b0),
    .ODDR_MODE("FALSE"),
    .OSERDES_D_BYPASS("FALSE"),
    .OSERDES_T_BYPASS("FALSE"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .SIM_VERSION(2.000000)) 
    oserdes_cm
       (.CLK(tx_clkdiv2),
        .CLKDIV(tx_clkdiv4),
        .D({1'b0,1'b0,1'b0,1'b0,\tx_data_reg_n_0_[3] ,\tx_data_reg_n_0_[2] ,\tx_data_reg_n_0_[1] ,\tx_data_reg_n_0_[0] }),
        .OQ(oserdes_out),
        .RST(RST0),
        .T(1'b0),
        .T_OUT(NLW_oserdes_cm_T_OUT_UNCONNECTED));
  LUT1 #(
    .INIT(2'h1)) 
    oserdes_cm_i_1
       (.I0(\tx_data_reg[0]_0 ),
        .O(RST0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_addr[0]_i_1__3 
       (.I0(rd_addr_reg[0]),
        .O(p_0_in__3[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_addr[1]_i_1 
       (.I0(rd_addr_reg[1]),
        .I1(rd_addr_reg[0]),
        .O(p_0_in__3[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_addr[2]_i_1__3 
       (.I0(rd_addr_reg[2]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .O(p_0_in__3[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_addr[3]_i_1__3 
       (.I0(rd_addr_reg[3]),
        .I1(rd_addr_reg[1]),
        .I2(rd_addr_reg[0]),
        .I3(rd_addr_reg[2]),
        .O(p_0_in__3[3]));
  FDRE \rd_addr_reg[0] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__3[0]),
        .Q(rd_addr_reg[0]),
        .R(RST0));
  FDRE \rd_addr_reg[1] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__3[1]),
        .Q(rd_addr_reg[1]),
        .R(RST0));
  FDRE \rd_addr_reg[2] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__3[2]),
        .Q(rd_addr_reg[2]),
        .R(RST0));
  FDRE \rd_addr_reg[3] 
       (.C(tx_clkdiv4),
        .CE(rd_addr),
        .D(p_0_in__3[3]),
        .Q(rd_addr_reg[3]),
        .R(RST0));
  FDRE \rd_last_reg[1] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[1]),
        .Q(rd_last[1]),
        .R(1'b0));
  FDRE \rd_last_reg[2] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[2]),
        .Q(rd_last[2]),
        .R(1'b0));
  FDRE \rd_last_reg[3] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[3]),
        .Q(rd_last[3]),
        .R(1'b0));
  FDRE \rd_last_reg[4] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[4]),
        .Q(rd_last[4]),
        .R(1'b0));
  FDRE \rd_last_reg[5] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[5]),
        .Q(rd_last[5]),
        .R(1'b0));
  FDRE \rd_last_reg[6] 
       (.C(tx_clkdiv4),
        .CE(1'b1),
        .D(rd_curr[6]),
        .Q(rd_last[6]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[0]_i_2__3 
       (.I0(rd_last[5]),
        .I1(rd_last[1]),
        .I2(rd_state__0[1]),
        .I3(rd_last[4]),
        .I4(rd_addr),
        .I5(rd_curr[0]),
        .O(\tx_data[0]_i_2__3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[0]_i_3__3 
       (.I0(rd_last[3]),
        .I1(rd_state__0[1]),
        .I2(rd_last[6]),
        .I3(rd_addr),
        .I4(rd_last[2]),
        .O(\tx_data[0]_i_3__3_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[1]_i_2__3 
       (.I0(rd_last[6]),
        .I1(rd_last[2]),
        .I2(rd_state__0[1]),
        .I3(rd_last[5]),
        .I4(rd_addr),
        .I5(rd_curr[1]),
        .O(\tx_data[1]_i_2__3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[1]_i_3__3 
       (.I0(rd_last[4]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[0]),
        .I3(rd_addr),
        .I4(rd_last[3]),
        .O(\tx_data[1]_i_3__3_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[2]_i_2__3 
       (.I0(rd_curr[0]),
        .I1(rd_last[3]),
        .I2(rd_state__0[1]),
        .I3(rd_last[6]),
        .I4(rd_addr),
        .I5(rd_curr[2]),
        .O(\tx_data[2]_i_2__3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[2]_i_3__3 
       (.I0(rd_last[5]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[1]),
        .I3(rd_addr),
        .I4(rd_last[4]),
        .O(\tx_data[2]_i_3__3_n_0 ));
  LUT4 #(
    .INIT(16'hDF00)) 
    \tx_data[3]_i_1__3 
       (.I0(rd_state__0[2]),
        .I1(rd_addr),
        .I2(rd_state__0[1]),
        .I3(\tx_data_reg[0]_0 ),
        .O(\tx_data[3]_i_1__3_n_0 ));
  LUT6 #(
    .INIT(64'hCFCFAFA0C0C0AFA0)) 
    \tx_data[3]_i_3__3 
       (.I0(rd_curr[1]),
        .I1(rd_last[4]),
        .I2(rd_state__0[1]),
        .I3(rd_curr[0]),
        .I4(rd_addr),
        .I5(rd_curr[3]),
        .O(\tx_data[3]_i_3__3_n_0 ));
  LUT5 #(
    .INIT(32'hBBB888B8)) 
    \tx_data[3]_i_4__3 
       (.I0(rd_last[6]),
        .I1(rd_state__0[1]),
        .I2(rd_curr[2]),
        .I3(rd_addr),
        .I4(rd_last[5]),
        .O(\tx_data[3]_i_4__3_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__3_n_0 ),
        .D(tx_data[0]),
        .Q(\tx_data_reg_n_0_[0] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[0]_i_1__3 
       (.I0(\tx_data[0]_i_2__3_n_0 ),
        .I1(\tx_data[0]_i_3__3_n_0 ),
        .O(tx_data[0]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[1] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__3_n_0 ),
        .D(tx_data[1]),
        .Q(\tx_data_reg_n_0_[1] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[1]_i_1__3 
       (.I0(\tx_data[1]_i_2__3_n_0 ),
        .I1(\tx_data[1]_i_3__3_n_0 ),
        .O(tx_data[1]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[2] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__3_n_0 ),
        .D(tx_data[2]),
        .Q(\tx_data_reg_n_0_[2] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[2]_i_1__3 
       (.I0(\tx_data[2]_i_2__3_n_0 ),
        .I1(\tx_data[2]_i_3__3_n_0 ),
        .O(tx_data[2]),
        .S(rd_state__0[2]));
  FDRE \tx_data_reg[3] 
       (.C(tx_clkdiv4),
        .CE(\tx_data[3]_i_1__3_n_0 ),
        .D(tx_data[3]),
        .Q(\tx_data_reg_n_0_[3] ),
        .R(1'b0));
  MUXF7 \tx_data_reg[3]_i_2__3 
       (.I0(\tx_data[3]_i_3__3_n_0 ),
        .I1(\tx_data[3]_i_4__3_n_0 ),
        .O(tx_data[3]),
        .S(rd_state__0[2]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
