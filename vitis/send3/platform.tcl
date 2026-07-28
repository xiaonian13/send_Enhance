# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\19916\Desktop\send3\vitis\send3\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\19916\Desktop\send3\vitis\send3\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {send3}\
-hw {C:\Users\19916\Desktop\send3\myproj\design_1_wrapper.xsa}\
-proc {psu_cortexa53_0} -os {standalone} -arch {64-bit} -fsbl-target {psu_cortexa53_0} -out {C:/Users/19916/Desktop/send3/vitis}

platform write
platform generate -domains 
platform active {send3}
bsp reload
bsp setlib -name lwip211 -ver 2.0
bsp config ip_frag_max_mtu "1500"
bsp config ip_reass_max_pbufs "128"
bsp config ip_reassembly "1"
bsp config mem_size "524288"
bsp config memp_n_pbuf "1024"
bsp config tcp_wnd "65535"
bsp config mem_size "131072"
bsp config memp_n_tcp_seg "1024"
bsp write
bsp reload
catch {bsp regenerate}
platform generate
platform config -updatehw {C:/Users/19916/Desktop/send3/vivado/project_1/design_1_wrapper.xsa}
platform generate -domains 
bsp reload
bsp reload
platform generate -domains 
platform config -updatehw {C:/Users/19916/Desktop/send3/vivado/project_1/design_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {C:/Users/19916/Desktop/send3/vivado/project_1/design_1_wrapper.xsa}
platform generate -domains 
platform active {send3}
bsp reload
platform generate -domains 
platform generate -domains 
