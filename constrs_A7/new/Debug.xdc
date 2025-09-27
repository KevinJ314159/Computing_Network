create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 4 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER true [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL true [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list u_SFP_Top_A7_Camera/u_aurora_8b10b_5g_support2/clock_module_i/CLK]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 10 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[0]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[1]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[2]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[3]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[4]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[5]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[6]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[7]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[8]} {MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tdata[9]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 8 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[0]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[1]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[2]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[3]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[4]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[5]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[6]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_Data[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 8 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[0]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[1]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[2]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[3]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[4]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[5]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[6]} {MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_Data[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 40 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[0]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[1]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[2]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[3]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[4]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[5]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[6]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[7]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[8]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[9]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[10]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[11]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[12]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[13]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[14]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[15]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[16]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[17]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[18]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[19]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[20]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[21]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[22]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[23]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[24]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[25]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[26]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[27]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[28]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[29]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[30]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[31]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[32]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[33]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[34]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[35]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[36]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[37]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[38]} {MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tdata[39]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 32 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {u_SFP_Top_A7_Camera/AXI_RX_TData_0[0]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[1]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[2]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[3]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[4]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[5]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[6]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[7]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[8]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[9]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[10]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[11]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[12]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[13]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[14]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[15]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[16]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[17]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[18]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[19]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[20]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[21]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[22]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[23]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[24]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[25]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[26]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[27]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[28]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[29]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[30]} {u_SFP_Top_A7_Camera/AXI_RX_TData_0[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 1 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list u_SFP_Top_A7_Camera/AXI_RX_TLast_0]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 1 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list u_SFP_Top_A7_Camera/AXI_RX_TValid_0]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 1 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_HS]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 1 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_0_VS]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 1 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_HS]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 1 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list MIPI_Bayer_To_DVP_Bayer/DVP_Bayer_1_VS]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 1 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tlast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 1 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tuser]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 1 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_Bayer10_Tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 1 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tlast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 1 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tuser]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 1 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list MIPI_Bayer_To_DVP_Bayer/Video_0_RAW40_Tvalid]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets SFP_Clk]
