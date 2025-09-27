/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-07-05
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    
 Additional Comments: 

************************************************************************************/

module SFP_Top_A7_Camera(
    input                 i_clk_init,
    input                 i_rst_n,
 
    output                o_camera_config_ready,
    output  [1023:0]      o_camera_config_value,

    //Read data from the interface and sent it by SFP TX module
    output                o_tx_fifo_ready,
    input                 i_tx_fifo_ready_ack,//when it's done, valid this signal
    input                 i_tx_fifo_last,
    input                 i_tx_fifo_en,
    input   [31:0]        i_tx_fifo_data,

    output                o_rx_fifo_ready,
    input                 i_rx_fifo_ready_ack,//when it's done, valid this signal
    input                 i_rx_fifo_en,
    output  [31:0]        o_rx_fifo_data,


    output  [1:0]         o_sfp_status,
    output                o_sfp_user_clk,
         
    input                 i_sfp_clk_p,
    input                 i_sfp_clk_n,
    input   [1:0]         i_sfp_rxp,
    input   [1:0]         i_sfp_rxn,
    output  [1:0]         o_sfp_txp,
    output  [1:0]         o_sfp_txn
    );
parameter  Pra_Block_Package_Size = 4096;//unit is 8bit

localparam Pra_Block_Package_Size_8Bit = Pra_Block_Package_Size;
localparam Pra_Block_Package_Size_16Bit = Pra_Block_Package_Size>>1;
localparam Pra_Block_Package_Size_32Bit = Pra_Block_Package_Size>>2;
localparam Pra_Block_Package_Size_64Bit = Pra_Block_Package_Size>>3;
localparam Pra_Block_Package_Size_128Bit = Pra_Block_Package_Size>>4;
localparam Pra_Block_Package_Size_512Bit = Pra_Block_Package_Size>>6;




logic [31:0]         AXI_TX_TData_0;
logic [3:0]          AXI_TX_TKeep_0;
logic                AXI_TX_TValid_0;
logic                AXI_TX_TLast_0; 
logic                AXI_TX_TReady_0;

(* mark_debug = "TRUE" *)logic [31:0]         AXI_RX_TData_0;
(* mark_debug = "TRUE" *)logic [3:0]          AXI_RX_TKeep_0;
(* mark_debug = "TRUE" *)logic                AXI_RX_TValid_0;
(* mark_debug = "TRUE" *)logic                AXI_RX_TLast_0;
 
logic [31:0]         AXI_TX_TData_1;
logic [3:0]          AXI_TX_TKeep_1;
logic                AXI_TX_TValid_1;
logic                AXI_TX_TLast_1; 
logic                AXI_TX_TReady_1;
 
logic [31:0]         AXI_RX_TData_1;
logic [3:0]          AXI_RX_TKeep_1;
logic                AXI_RX_TValid_1;
logic                AXI_RX_TLast_1;


logic User_Clk;


/*************************************************************************

**************************************************************************/
logic SFP_Link_Status;

SFP_TX_Buffer #(
    .Pra_Block_Package_Size ( Pra_Block_Package_Size ))
 u_SFP_TX_Buffer_0 (
    .i_clk                   ( User_Clk               ),

    .o_fifo_write_ready      ( o_tx_fifo_ready        ),
    .i_fifo_write_ready_ack  ( i_tx_fifo_ready_ack    ),//not used by now
    .i_fifo_write_en         ( i_tx_fifo_en     ),
    .i_fifo_write_last       ( i_tx_fifo_last   ),
    .i_fifo_write_data       ( i_tx_fifo_data   ),

    .i_s_axi_tx_tready       ( AXI_TX_TReady_0   ),
    .o_s_axi_tx_tdata        ( AXI_TX_TData_0    ),
    .o_s_axi_tx_tkeep        ( AXI_TX_TKeep_0    ),
    .o_s_axi_tx_tvalid       ( AXI_TX_TValid_0   ),
    .o_s_axi_tx_tlast        ( AXI_TX_TLast_0    )
);

// SFP_RX_Buffer #(
//     .Pra_Block_Package_Size ( Pra_Block_Package_Size ))
//  u_SFP_RX_Buffer_0 (
//     .i_clk                   ( User_Clk               ),
//     .i_rst_n                 ( SFP_Link_Status             ),

//     .o_fifo_read_ready       ( o_rx_fifo_ready        ),
//     .i_fifo_read_ready_ack   ( i_rx_fifo_ready_ack    ),
//     .o_fifo_read_data        ( o_rx_fifo_data    ),
//     .i_fifo_read_en          ( i_rx_fifo_en      ),

//     .i_m_axi_rx_tdata        ( AXI_RX_TData_0    ),
//     .i_m_axi_rx_tkeep        ( AXI_RX_TKeep_0    ),
//     .i_m_axi_rx_tvalid       ( AXI_RX_TValid_0   ),
//     .i_m_axi_rx_tlast        ( AXI_RX_TLast_0    )
// );

SFP_Config_Camera  u_SFP_Config_Camera (
    .i_clk                   ( User_Clk                   ),
    .i_frame_length          ( Pra_Block_Package_Size_32Bit          ),
    .i_m_axi_rx_tdata        ( AXI_RX_TData_0        ),
    .i_m_axi_rx_tkeep        ( AXI_RX_TKeep_0        ),
    .i_m_axi_rx_tvalid       ( AXI_RX_TValid_0       ),
    .i_m_axi_rx_tlast        ( AXI_RX_TLast_0        ),

    .o_camera_config_ready   ( o_camera_config_ready   ),
    .o_camera_config_value   ( o_camera_config_value   )
);

/*************************************************************************
                    Aurora IP
**************************************************************************/

logic [1:0] Frame_Error;
logic [1:0] Hard_Error;
logic [1:0] Soft_Error;
logic [1:0] Lane_UP;
logic [1:0] Channel_UP;

assign o_sfp_status[0]=Channel_UP[0]&Lane_UP[0];
assign o_sfp_status[1]=Channel_UP[1]&Lane_UP[1];

assign SFP_Link_Status=Channel_UP[0]&Lane_UP[0];

//out
logic GT_TX_Lock;
logic GT_PLL_Locked;
logic Clk_Init_Out;
logic [1:0]Link_Reset_Out;
logic [1:0]System_Reset_Out;

logic GT_Reset;
logic Power_Down;
logic [2:0] Loopback;
logic Reset_Init;

assign Loopback=3'b000;
assign Reset_Init=1'b0;
assign GT_Reset=1'b0;
assign Power_Down=1'b0;
assign o_sfp_user_clk=User_Clk;




`ifdef Define_Sim
assign User_Clk=i_clk_init;
assign AXI_TX_TReady_0=1'b1;
assign AXI_TX_TReady_1=1'b1;

`else
aurora_8b10b_5g_support2  u_aurora_8b10b_5g_support2 (
    .s_axi_tx_tdata_0        ( AXI_TX_TData_0     ),
    .s_axi_tx_tkeep_0        ( AXI_TX_TKeep_0     ),
    .s_axi_tx_tvalid_0       ( AXI_TX_TValid_0    ),
    .s_axi_tx_tlast_0        ( AXI_TX_TLast_0     ),
    .s_axi_tx_tready_0       ( AXI_TX_TReady_0    ),

    .m_axi_rx_tdata_0        ( AXI_RX_TData_0     ),
    .m_axi_rx_tkeep_0        ( AXI_RX_TKeep_0     ),
    .m_axi_rx_tvalid_0       ( AXI_RX_TValid_0    ),
    .m_axi_rx_tlast_0        ( AXI_RX_TLast_0     ),
    

    .s_axi_tx_tdata_1        ( AXI_TX_TData_1     ),
    .s_axi_tx_tkeep_1        ( AXI_TX_TKeep_1     ),
    .s_axi_tx_tvalid_1       ( AXI_TX_TValid_1    ),
    .s_axi_tx_tlast_1        ( AXI_TX_TLast_1     ),
    .s_axi_tx_tready_1       ( AXI_TX_TReady_1    ),

    .m_axi_rx_tdata_1        ( AXI_RX_TData_1     ),
    .m_axi_rx_tkeep_1        ( AXI_RX_TKeep_1     ),
    .m_axi_rx_tvalid_1       ( AXI_RX_TValid_1    ),
    .m_axi_rx_tlast_1        ( AXI_RX_TLast_1     ),

    .rxp                     ( i_sfp_rxp            ),
    .rxn                     ( i_sfp_rxn            ),
    .txp                     ( o_sfp_txp            ),
    .txn                     ( o_sfp_txn            ),
    .gt_refclk1_p            ( i_sfp_clk_p         ),
    .gt_refclk1_n            ( i_sfp_clk_n         ),
    .init_clk_p              ( i_clk_init           ),
    .init_clk_n              (            ),

    .frame_err               ( Frame_Error            ),
    .hard_err                ( Hard_Error             ),
    .soft_err                ( Soft_Error             ),
    .lane_up                 ( Lane_UP              ),
    .channel_up              ( Channel_UP           ),
    
    .gt_reset                ( GT_Reset             ),
    .reset                   ( Reset_Init                ),
    .power_down              ( Power_Down           ),
    .loopback                ( Loopback             ),
    .drpclk_in               ( i_clk_init            ),
    .drpaddr_in              ( 9'h0           ),
    .drpen_in                ( 1'b0             ),
    .drpdi_in                ( 16'd0             ),
    .drpwe_in                ( 1'b0             ),
    .user_clk_out            ( User_Clk         ),
    .tx_lock                 ( GT_TX_Lock              ),
    .init_clk_out            ( Clk_Init_Out         ),
    .tx_resetdone_out        (      ),
    .rx_resetdone_out        (      ),
    .link_reset_out          ( Link_Reset_Out       ),
    .sys_reset_out           ( System_Reset_Out        ),
    .drprdy_out              (            ),
    .drpdo_out               (             ),
    .pll_not_locked_out      ( GT_PLL_Locked   )
);
`endif

endmodule
