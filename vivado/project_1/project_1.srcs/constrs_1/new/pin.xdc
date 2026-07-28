# ==============================================================================
# System Clock and Reset
# ==============================================================================
create_clock -period 5.000 -name i_clk_200m_p -waveform {0.000 2.500} [get_ports i_clk_200m_p]

set_property PACKAGE_PIN AL8 [get_ports i_clk_200m_p]
set_property IOSTANDARD DIFF_SSTL12 [get_ports i_clk_200m_p]

set_property PACKAGE_PIN F16 [get_ports i_rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports i_rst_n]

set_property PACKAGE_PIN F15 [get_ports i_key_2]
set_property IOSTANDARD LVCMOS33 [get_ports i_key_2]

# ==============================================================================
# Ethernet Interface
# ==============================================================================
set_property PACKAGE_PIN AA7 [get_ports eth_rxc]
set_property IOSTANDARD LVCMOS18 [get_ports eth_rxc]

set_property PACKAGE_PIN AC8 [get_ports eth_txc]
set_property IOSTANDARD LVCMOS18 [get_ports eth_txc]

set_property PACKAGE_PIN AB9 [get_ports eth_rx_ctl]
set_property IOSTANDARD LVCMOS18 [get_ports eth_rx_ctl]

set_property PACKAGE_PIN AB8 [get_ports eth_tx_ctl]
set_property IOSTANDARD LVCMOS18 [get_ports eth_tx_ctl]

set_property PACKAGE_PIN AB11 [get_ports {eth_rxd[3]}]
set_property PACKAGE_PIN AB10 [get_ports {eth_rxd[2]}]
set_property PACKAGE_PIN AB4  [get_ports {eth_rxd[1]}]
set_property PACKAGE_PIN AC4  [get_ports {eth_rxd[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {eth_rxd[*]}]

set_property PACKAGE_PIN AA12 [get_ports {eth_txd[3]}]
set_property PACKAGE_PIN AA6  [get_ports {eth_txd[2]}]
set_property PACKAGE_PIN AC12 [get_ports {eth_txd[1]}]
set_property PACKAGE_PIN AC11 [get_ports {eth_txd[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {eth_txd[*]}]

# ==============================================================================
# Camera Link RX (Frame Grabber Interface)
# ==============================================================================
# Clock Lane
set_property PACKAGE_PIN R10 [get_ports FG_X_CLK_P]

# Data Lanes
set_property PACKAGE_PIN U9  [get_ports {FG_X_DAT_P[0]}]
set_property PACKAGE_PIN T12 [get_ports {FG_X_DAT_P[1]}]
set_property PACKAGE_PIN N9  [get_ports {FG_X_DAT_P[2]}]
set_property PACKAGE_PIN M11 [get_ports {FG_X_DAT_P[3]}]

# IO Standard (LVDS) - Applied to both P and N sides
set_property IOSTANDARD LVDS [get_ports FG_X_CLK*]
set_property IOSTANDARD LVDS [get_ports FG_X_DAT*]

# ==============================================================================
# Camera Link TX (Camera Simulator Interface)
# ==============================================================================
# Note: Logic inversion (if needed) is handled in FPGA logic, not constraints.

# Clock Lane
set_property PACKAGE_PIN V6 [get_ports CA_X_CLK_P]

# Data Lanes
set_property PACKAGE_PIN V8  [get_ports {CA_X_DAT_P[0]}]
set_property PACKAGE_PIN Y8  [get_ports {CA_X_DAT_P[1]}]
set_property PACKAGE_PIN V12 [get_ports {CA_X_DAT_P[2]}]
set_property PACKAGE_PIN U5  [get_ports {CA_X_DAT_P[3]}]

# IO Standard (LVDS) - Applied to both P and N sides
set_property IOSTANDARD LVDS [get_ports CA_X_CLK*]
set_property IOSTANDARD LVDS [get_ports CA_X_DAT*]