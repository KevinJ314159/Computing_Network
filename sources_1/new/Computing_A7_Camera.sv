`timescale 1ns / 1ps
/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-07-15
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 

    (* mark_debug = "TRUE" *)


 Additional Comments: 

************************************************************************************/


module Computing_A7_Camera(
    input             I_SYS_CLK_P,
    input             I_SYS_CLK_N,

    input             I_SYS_RESET,

    output            O_LED,
    output   [3:0]    O_DEBUG_LED,

    //MIPI IIC interface
    output            O_MIPI_0_CSI_RSTN,
    output            O_MIPI_0_CMOS_SCL,
    inout             IO_MIPI_0_CMOS_SDA,

    output            O_MIPI_1_CSI_RSTN,
    output            O_MIPI_1_CMOS_SCL,
    inout             IO_MIPI_1_CMOS_SDA,
    //MIPI HS LP interface
    input             I_MIPI_0_CLK_HS_RXP,
    input             I_MIPI_0_CLK_HS_RXN,
    input    [3:0]    I_MIPI_0_Data_HS_RXP,
    input    [3:0]    I_MIPI_0_Data_HS_RXN,
    input             I_MIPI_0_CLK_LP_RXP,
    input             I_MIPI_0_CLK_LP_RXN,
    input    [3:0]    I_MIPI_0_Data_LP_RXP,
    input    [3:0]    I_MIPI_0_Data_LP_RXN,

    input             I_MIPI_1_CLK_HS_RXP,
    input             I_MIPI_1_CLK_HS_RXN,
    input    [3:0]    I_MIPI_1_Data_HS_RXP,
    input    [3:0]    I_MIPI_1_Data_HS_RXN,
    input             I_MIPI_1_CLK_LP_RXP,
    input             I_MIPI_1_CLK_LP_RXN,
    input    [3:0]    I_MIPI_1_Data_LP_RXP,
    input    [3:0]    I_MIPI_1_Data_LP_RXN,
    //SFP interface
    input             I_SFP_CLK_P,
    input             I_SFP_CLK_N,
    input    [1:0]    I_SFP_RX_P,
    input    [1:0]    I_SFP_RX_N,
    output   [1:0]    O_SFP_TX_P,
    output   [1:0]    O_SFP_TX_N
    );




parameter Pra_Version   =32'h68616e60;
parameter Pra_Build_ID  =32'h20230709;

parameter Pra_Resolution_Width      =1080;
parameter Pra_Resolution_Heigh      =720;

parameter  Pra_Block_Package_Size = 4096;//unit is 8bit

/*************************************************************************
                PLL
**************************************************************************/

logic        Clk_25M;
logic        Clk_50M;
logic        Clk_100M;
logic        Clk_200M;
logic        PLL_Locked;

PLL PLL
(
// Clock out ports
.clk_25m(Clk_25M),     // output clk_25m
.clk_50m(Clk_50M),     // output clk_50m
.clk_100m(Clk_100M),     // output clk_100m
.clk_200m(Clk_200M),     // output clk_200m
// Status and control signals
.reset(1'b0), // input reset
.locked(PLL_Locked),       // output locked
// Clock in ports
.clk_in1_p(I_SYS_CLK_P),    // input clk_in1_p
.clk_in1_n(I_SYS_CLK_N));    // input clk_in1_n

logic SFP_Clk;

/*************************************************************************
                Reset
**************************************************************************/
logic Init_Done;
logic SFP_Reset;
logic SFP_Reset_Temp;
logic MIPI_Reset;
logic MIPI_Reset_Temp;

Common_System_Initial  u_Common_System_Initial (
    .i_clk                   ( Clk_50M         ),
    .i_rst_n                 ( PLL_Locked      ),
    .i_initial_time          ( 32'd1_000_000   ),//wait untile the camera is working correctly

    .o_initial_done          ( Init_Done       )
);


assign SFP_Reset_Temp=PLL_Locked&Init_Done;
assign MIPI_Reset_Temp=PLL_Locked&Init_Done;

Timing_Async_Reset  u_Timing_Async_Reset_MIPI (
    .i_clk                   ( Clk_200M           ),
    .i_in                    ( MIPI_Reset_Temp    ),

    .o_out                   ( MIPI_Reset         )
);

/*************************************************************************
                MIPI_To_DVP
**************************************************************************/
parameter Pra_Image_Bayer_Width=8;

Interface_Image #(.Pra_Width(Pra_Image_Bayer_Width)) Interface_Image_Bayer_0();
Interface_Image #(.Pra_Width(Pra_Image_Bayer_Width)) Interface_Image_Bayer_1();


MIPI_Bayer_To_DVP_Bayer  #(
    .Pra_Resolution_Width ( Pra_Resolution_Width  ),
    .Pra_Resolution_Heigh ( Pra_Resolution_Heigh  ))
MIPI_Bayer_To_DVP_Bayer (
    .i_clk                   ( SFP_Clk            ),//user data clock
    
    .i_mipi_clk              ( Clk_200M           ),//MIPI ref clock
    .i_mipi_rst_n            ( MIPI_Reset         ),

    .i_mipi_0_clk_hs_rxp     ( I_MIPI_0_CLK_HS_RXP    ),
    .i_mipi_0_clk_hs_rxn     ( I_MIPI_0_CLK_HS_RXN    ),
    .i_mipi_0_data_hs_rxp    ( I_MIPI_0_Data_HS_RXP   ),
    .i_mipi_0_data_hs_rxn    ( I_MIPI_0_Data_HS_RXN   ),
    .i_mipi_0_clk_lp_rxp     ( I_MIPI_0_CLK_LP_RXP    ),
    .i_mipi_0_clk_lp_rxn     ( I_MIPI_0_CLK_LP_RXN    ),
    .i_mipi_0_data_lp_rxp    ( I_MIPI_0_Data_LP_RXP   ),
    .i_mipi_0_data_lp_rxn    ( I_MIPI_0_Data_LP_RXN   ),

    .i_mipi_1_clk_hs_rxp     ( I_MIPI_1_CLK_HS_RXP    ),
    .i_mipi_1_clk_hs_rxn     ( I_MIPI_1_CLK_HS_RXN    ),
    .i_mipi_1_data_hs_rxp    ( I_MIPI_1_Data_HS_RXP   ),
    .i_mipi_1_data_hs_rxn    ( I_MIPI_1_Data_HS_RXN   ),
    .i_mipi_1_clk_lp_rxp     ( I_MIPI_1_CLK_LP_RXP    ),
    .i_mipi_1_clk_lp_rxn     ( I_MIPI_1_CLK_LP_RXN    ),
    .i_mipi_1_data_lp_rxp    ( I_MIPI_1_Data_LP_RXP   ),
    .i_mipi_1_data_lp_rxn    ( I_MIPI_1_Data_LP_RXN   ),

    .o_image_bayer_0         ( Interface_Image_Bayer_0),
    .o_image_bayer_1         ( Interface_Image_Bayer_1) 
);

/*************************************************************************
                DIP
**************************************************************************/

localparam Pra_Image_0_Bayer                          =32'h0000_0000;
localparam Pra_Image_1_Bayer                          =32'h0000_0100;

// localparam Pra_Image_Bypass_0                         =32'h0000_1000;
// localparam Pra_Image_Crop_0                           =32'h0000_2000;
// localparam Pra_Image_0_Normalize                      =32'h0000_3000;

// localparam Pra_Image_0_Gray                           =32'h0000_4000;
// localparam Pra_Image_0_ORB_Descriptor                 =32'h0000_5000;
// localparam Pra_Image_0_Downsample_22_Gray             =32'h0002_4000;
// localparam Pra_Image_0_Downsample_22_ORB_Descriptor   =32'h0002_5000;
// localparam Pra_Image_0_Downsample_44_Gray             =32'h0004_4000;
// localparam Pra_Image_0_Downsample_44_ORB_Descriptor   =32'h0004_5000;

// localparam Pra_Image_1_Gray                           =32'h0000_4100;
// localparam Pra_Image_1_ORB_Descriptor                 =32'h0000_5100;
// localparam Pra_Image_1_Downsample_22_Gray             =32'h0002_4100;
// localparam Pra_Image_1_Downsample_22_ORB_Descriptor   =32'h0002_5100;
// localparam Pra_Image_1_Downsample_44_Gray             =32'h0004_4100;
// localparam Pra_Image_1_Downsample_44_ORB_Descriptor   =32'h0004_5100;

logic           Bayer_Buffer_0_Ready          ;
logic           Bayer_Buffer_0_Ready_Done_Ack ;
logic           Bayer_Buffer_0_Read_En        ;
logic [31:0]    Bayer_Buffer_0_Read_Data      ;

logic           Bayer_Buffer_1_Ready          ;
logic           Bayer_Buffer_1_Ready_Done_Ack ;
logic           Bayer_Buffer_1_Read_En        ;
logic [31:0]    Bayer_Buffer_1_Read_Data      ;

Interface_Convert_DVP_SFP_Buffer #(
    .Pra_Version             ( Pra_Version             ),
    .Pra_Build_ID            ( Pra_Build_ID            ),
    .Pra_Package_Information ( Pra_Image_0_Bayer       ))
Interface_Convert_DVP_SFP_Buffer_Bayer_0 (
    .i_image_clk              ( SFP_Clk                         ),
    .i_image                  ( Interface_Image_Bayer_0         ),

    .i_buffer_clk             ( SFP_Clk                         ),
    .o_buffer_ready           ( Bayer_Buffer_0_Ready            ),
    .i_buffer_ready_done_ack  ( Bayer_Buffer_0_Ready_Done_Ack   ),
    .i_buffer_read_en         ( Bayer_Buffer_0_Read_En          ),
    .o_buffer_read_data       ( Bayer_Buffer_0_Read_Data        )
);

Interface_Convert_DVP_SFP_Buffer #(
    .Pra_Version             ( Pra_Version             ),
    .Pra_Build_ID            ( Pra_Build_ID            ),
    .Pra_Package_Information ( Pra_Image_1_Bayer       ))
Interface_Convert_DVP_SFP_Buffer_Bayer_1 (
    .i_image_clk              ( SFP_Clk                         ),
    .i_image                  ( Interface_Image_Bayer_1         ),

    .i_buffer_clk             ( SFP_Clk                         ),
    .o_buffer_ready           ( Bayer_Buffer_1_Ready            ),
    .i_buffer_ready_done_ack  ( Bayer_Buffer_1_Ready_Done_Ack   ),
    .i_buffer_read_en         ( Bayer_Buffer_1_Read_En          ),
    .o_buffer_read_data       ( Bayer_Buffer_1_Read_Data        )
);

/*************************************************************************
                Interface_Convert_SFP_Buffer_N_To_1
**************************************************************************/

logic           Camera_Buffer_Ready     ;
logic           Camera_Buffer_Ready_Ack ;
logic           Camera_Buffer_En        ;
logic           Camera_Buffer_Last      ;
logic [31:0]    Camera_Buffer_Data      ;


Interface_Convert_SFP_Buffer_N_To_1 #(
    .Pra_Block_Package_Size ( Pra_Block_Package_Size ))//unit is 8bit
Interface_Convert_SFP_Buffer_N_To_1 (
    .i_clk                         ( SFP_Clk                         ),
    .i_in_buffer_0_ready           ( Bayer_Buffer_0_Ready            ),
    .o_in_buffer_0_ready_done_ack  ( Bayer_Buffer_0_Ready_Done_Ack   ),
    .o_in_buffer_0_read_en         ( Bayer_Buffer_0_Read_En          ),
    .i_in_buffer_0_read_data       ( Bayer_Buffer_0_Read_Data        ),
    .i_in_buffer_1_ready           ( Bayer_Buffer_1_Ready            ),
    .o_in_buffer_1_ready_done_ack  ( Bayer_Buffer_1_Ready_Done_Ack   ),
    .o_in_buffer_1_read_en         ( Bayer_Buffer_1_Read_En          ),
    .i_in_buffer_1_read_data       ( Bayer_Buffer_1_Read_Data        ),

    .i_in_buffer_2_ready           (    ),
    .o_in_buffer_2_ready_done_ack  (    ),
    .o_in_buffer_2_read_en         (    ),
    .i_in_buffer_2_read_data       (    ),
    .i_in_buffer_3_ready           (    ),
    .o_in_buffer_3_ready_done_ack  (    ),
    .o_in_buffer_3_read_en         (    ),
    .i_in_buffer_3_read_data       (    ),
    .i_in_buffer_4_ready           (    ),
    .o_in_buffer_4_ready_done_ack  (    ),
    .o_in_buffer_4_read_en         (    ),
    .i_in_buffer_4_read_data       (    ),
    .i_in_buffer_5_ready           (    ),
    .o_in_buffer_5_ready_done_ack  (    ),
    .o_in_buffer_5_read_en         (    ),
    .i_in_buffer_5_read_data       (    ),
    .i_in_buffer_6_ready           (    ),
    .o_in_buffer_6_ready_done_ack  (    ),
    .o_in_buffer_6_read_en         (    ),
    .i_in_buffer_6_read_data       (    ),
    .i_in_buffer_7_ready           (    ),
    .o_in_buffer_7_ready_done_ack  (    ),
    .o_in_buffer_7_read_en         (    ),
    .i_in_buffer_7_read_data       (    ),

    .i_out_buffer_ready            ( Camera_Buffer_Ready            ),
    .o_out_buffer_ready_ack        ( Camera_Buffer_Ready_Ack        ),
    .o_out_buffer_en               ( Camera_Buffer_En               ),
    .o_out_buffer_last             ( Camera_Buffer_Last             ),
    .o_out_buffer_data             ( Camera_Buffer_Data             )
);

logic           Camera_Config_Ready;
logic [1023:0]  Camera_Config_Value;

SFP_Top_A7_Camera #(
    .Pra_Block_Package_Size ( Pra_Block_Package_Size ))//unit is 8bit
u_SFP_Top_A7_Camera (
    .i_clk_init              ( Clk_50M            ),
    .i_rst_n                 ( SFP_Reset          ),

    .o_camera_config_ready   ( Camera_Config_Ready   ),
    .o_camera_config_value   ( Camera_Config_Value   ),

    .o_tx_fifo_ready         ( Camera_Buffer_Ready       ),
    .i_tx_fifo_ready_ack     ( Camera_Buffer_Ready_Ack   ),
    .i_tx_fifo_en            ( Camera_Buffer_En          ),
    .i_tx_fifo_last          ( Camera_Buffer_Last        ),
    .i_tx_fifo_data          ( Camera_Buffer_Data        ),

    .i_rx_fifo_ready_ack     (    ),
    .o_rx_fifo_ready         (    ),
    .i_rx_fifo_en            (    ),
    .o_rx_fifo_data          (    ),

    .o_sfp_status            ( SFP_Link_Status   ),
    .o_sfp_user_clk          ( SFP_Clk           ),

    .i_sfp_clk_p             ( I_SFP_CLK_P       ),
    .i_sfp_clk_n             ( I_SFP_CLK_N       ),
    .i_sfp_rxp               ( I_SFP_RX_P        ),
    .i_sfp_rxn               ( I_SFP_RX_N        ),
    .o_sfp_txp               ( O_SFP_TX_P        ),
    .o_sfp_txn               ( O_SFP_TX_N        )
);


/*************************************************************************
                Camera_Rigister_Config
**************************************************************************/

localparam Pra_Camera_Config_Value_Width=1024;

logic           CDC_Camera_Config_Ready;
logic [1023:0]  CDC_Camera_Config_Value;

Timing_Async_Ready  u_Timing_Async_Ready (
    .i_clk_in                ( SFP_Clk      ),
    .i_clk_out               ( Clk_25M     ),
    .i_ready_in              ( Camera_Config_Ready    ),

    .o_ready_out             ( CDC_Camera_Config_Ready   )
);

Timing_Single_Array_Sync #(
    .WIDTH(Pra_Camera_Config_Value_Width))
u_Timing_Single_Array_Sync (
    .i_clk                   ( Clk_25M   ),
    .i_in                    ( Camera_Config_Value    ),

    .o_out                   ( CDC_Camera_Config_Value   )
);

Camera_Rigister_Config  u_Camera_Rigister_Config (
    .i_clk                   ( Clk_25M               ),
    .i_rst_n                 ( PLL_Locked            ),
    .i_camera_config_ready   ( CDC_Camera_Config_Ready   ),
    .i_camera_config_value   ( CDC_Camera_Config_Value   ),

    .o_cmos_scl_0            ( O_MIPI_0_CMOS_SCL     ),
    .o_cmos_scl_1            ( O_MIPI_1_CMOS_SCL     ),

    .io_cmos_sda_0           ( IO_MIPI_0_CMOS_SDA    ),
    .io_cmos_sda_1           ( IO_MIPI_1_CMOS_SDA    )
);

assign O_MIPI_0_CSI_RSTN=PLL_Locked;
assign O_MIPI_1_CSI_RSTN=PLL_Locked;

endmodule
