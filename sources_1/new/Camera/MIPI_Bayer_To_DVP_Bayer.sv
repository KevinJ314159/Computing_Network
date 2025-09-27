/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-09-13
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    combine mipi camera interface to image_en,image_data interface to connect SFP module
    
 Additional Comments: 

************************************************************************************/

module MIPI_Bayer_To_DVP_Bayer(
    input                   i_clk,

    input                   i_mipi_clk,
    input                   i_mipi_rst_n,

    input                   i_mipi_0_clk_hs_rxp,
    input                   i_mipi_0_clk_hs_rxn,
    input    [3:0]          i_mipi_0_data_hs_rxp,
    input    [3:0]          i_mipi_0_data_hs_rxn,
    input                   i_mipi_0_clk_lp_rxp,
    input                   i_mipi_0_clk_lp_rxn,
    input    [3:0]          i_mipi_0_data_lp_rxp,
    input    [3:0]          i_mipi_0_data_lp_rxn,

    input                   i_mipi_1_clk_hs_rxp,
    input                   i_mipi_1_clk_hs_rxn,
    input    [3:0]          i_mipi_1_data_hs_rxp,
    input    [3:0]          i_mipi_1_data_hs_rxn,
    input                   i_mipi_1_clk_lp_rxp,
    input                   i_mipi_1_clk_lp_rxn,
    input    [3:0]          i_mipi_1_data_lp_rxp,
    input    [3:0]          i_mipi_1_data_lp_rxn,

    Interface_Image.O_Image         o_image_bayer_0,
    Interface_Image.O_Image         o_image_bayer_1 
    );


parameter Pra_Resolution_Width      =640;
parameter Pra_Resolution_Heigh      =480;


localparam Pra_Read_Burst_Length    =1020;//locked won't change


//MIPI receive data and output RAW10 data
(* mark_debug = "TRUE" *) logic            Video_0_RAW40_Tuser;
 logic            Video_0_RAW40_Tready;
(* mark_debug = "TRUE" *) logic            Video_0_RAW40_Tlast;
(* mark_debug = "TRUE" *) logic            Video_0_RAW40_Tvalid;
(* mark_debug = "TRUE" *) logic [39:0]     Video_0_RAW40_Tdata;
logic            Video_1_RAW40_Tuser;
logic            Video_1_RAW40_Tready;
logic            Video_1_RAW40_Tlast;
logic            Video_1_RAW40_Tvalid;
logic [39:0]     Video_1_RAW40_Tdata;

//recover data
(* mark_debug = "TRUE" *) logic            Video_0_Bayer10_Tuser;
 logic            Video_0_Bayer10_Tready;
(* mark_debug = "TRUE" *) logic            Video_0_Bayer10_Tlast;
(* mark_debug = "TRUE" *) logic            Video_0_Bayer10_Tvalid;
(* mark_debug = "TRUE" *) logic [9:0]      Video_0_Bayer10_Tdata;
logic            Video_1_Bayer10_Tuser;
logic            Video_1_Bayer10_Tready;
logic            Video_1_Bayer10_Tlast;
logic            Video_1_Bayer10_Tvalid;
logic [9:0]      Video_1_Bayer10_Tdata;


/************************************************************************************
https://zhuanlan.zhihu.com/p/146572204?utm_source=wechat_session&utm_medium=social&utm_oi=1316073984962949120&utm_campaign=shareopn

端口I/O描述
ref_clock_inI200M输入参考时钟
resetI复位，高有效
mipi_phy_if_clk_hs_n mipi_phy_if_clk_hs_pIHS链路差分时钟
mipi_phy_if_clk_lp_n mipi_phy_if_clk_lp_pILP链路差分时钟
mipi_phy_if_data_hs_n mipi_phy_if_data_hs_pIHS链路差分数据
mipi_phy_if_data_lp_n mipi_phy_if_data_lp_pILP链路差分数据
m_axis_video_aclkI视频输入时钟
m_axis_video_aresetnI视频输入复位，低有效
m_axis_video_treadyI视频输入准备信号
m_axis_video_tuserO视频输出的帧开始
m_axis_video_tlastO视频输出行结尾
m_axis_video_tvalidO视频输出数据有效
m_axis_video_tdataO视频输出数据

解串模块（csi_rx_4_lane_link）
协议解析模块（csi_rx_packet_handler）
RAW10bit（csi_rx_10bit_unpack）生成模块

csi_rx_4_lane_link,解串模块主要完成字节对齐和字对齐
csi_rx_packet_handler，解析数据协议，根据协议解出vsync_out，Line_valid，里面包括长短包判断，ECC校验产生valid等。
csi_rx_10bit_unpack：解包为RAW 10bit，如果是8bit则不需要此模块

************************************************************************************/

design_1_csi_4lane_raw10_0_1 csi_4lane_raw10_0 (
    .ref_clock_in            ( i_mipi_clk            ),
    .reset                   ( ~i_mipi_rst_n         ),
    .mipi_phy_if_clk_hs_n    ( i_mipi_0_clk_hs_rxn    ),
    .mipi_phy_if_clk_hs_p    ( i_mipi_0_clk_hs_rxp    ),
    .mipi_phy_if_clk_lp_n    ( i_mipi_0_clk_lp_rxn    ),
    .mipi_phy_if_clk_lp_p    ( i_mipi_0_clk_lp_rxp    ),
    .mipi_phy_if_data_hs_n   ( i_mipi_0_data_hs_rxn   ),
    .mipi_phy_if_data_hs_p   ( i_mipi_0_data_hs_rxp   ),
    .mipi_phy_if_data_lp_n   ( i_mipi_0_data_lp_rxn   ),
    .mipi_phy_if_data_lp_p   ( i_mipi_0_data_lp_rxp   ),

    .m_axis_video_aclk       ( i_clk                    ),
    .m_axis_video_aresetn    ( 1'b0                     ),
    .m_axis_video_tready     ( Video_0_RAW40_Tready     ),
    .m_axis_video_tuser      ( Video_0_RAW40_Tuser      ),
    .m_axis_video_tlast      ( Video_0_RAW40_Tlast      ),
    .m_axis_video_tvalid     ( Video_0_RAW40_Tvalid     ),
    .m_axis_video_tdata      ( Video_0_RAW40_Tdata      )
);

design_1_csi_4lane_raw10_0_1 csi_4lane_raw10_1 (
    .ref_clock_in            ( i_mipi_clk            ),
    .reset                   ( ~i_mipi_rst_n         ),
    .mipi_phy_if_clk_hs_n    ( i_mipi_1_clk_hs_rxn    ),
    .mipi_phy_if_clk_hs_p    ( i_mipi_1_clk_hs_rxp    ),
    .mipi_phy_if_clk_lp_n    ( i_mipi_1_clk_lp_rxn    ),
    .mipi_phy_if_clk_lp_p    ( i_mipi_1_clk_lp_rxp    ),
    .mipi_phy_if_data_hs_n   ( i_mipi_1_data_hs_rxn   ),
    .mipi_phy_if_data_hs_p   ( i_mipi_1_data_hs_rxp   ),
    .mipi_phy_if_data_lp_n   ( i_mipi_1_data_lp_rxn   ),
    .mipi_phy_if_data_lp_p   ( i_mipi_1_data_lp_rxp   ),

    .m_axis_video_aclk       ( i_clk                    ),
    .m_axis_video_aresetn    ( 1'b0                     ),
    .m_axis_video_tready     ( Video_1_RAW40_Tready     ),
    .m_axis_video_tuser      ( Video_1_RAW40_Tuser      ),
    .m_axis_video_tlast      ( Video_1_RAW40_Tlast      ),
    .m_axis_video_tvalid     ( Video_1_RAW40_Tvalid     ),
    .m_axis_video_tdata      ( Video_1_RAW40_Tdata      )
);


/************************************************************************************
--   Component specifications:
--     Input sample format: Bayer (single color)
--     Input sample size: 10 bits
--     Input sample count: 4 at a time
--     Output sample format: RGB
--     Output sample size: 32 bits (10 bits per color) + 2 unused bits(high 2 bits)
--     Output sample count: 1 at a time
--     Maximum resolution: 2048 x <any value> pixels;
--     Input-to-output latency: 4 StreamClk cycles.
************************************************************************************/

MIPI_Bayer_Convert_40Bit_2_10Bit  MIPI_Bayer_Convert_40Bit_2_10Bit_0 (
    .i_clk                   ( i_clk                  ),

    .o_s_axis_tready         ( Video_0_RAW40_Tready   ),
    .i_s_axis_tuser          ( Video_0_RAW40_Tuser    ),
    .i_s_axis_tlast          ( Video_0_RAW40_Tlast    ),
    .i_s_axis_tvalid         ( Video_0_RAW40_Tvalid   ),
    .i_s_axis_tdata          ( Video_0_RAW40_Tdata    ),

    .i_m_axis_tready         ( Video_0_Bayer10_Tready   ),
    .o_m_axis_tuser          ( Video_0_Bayer10_Tuser    ),
    .o_m_axis_tlast          ( Video_0_Bayer10_Tlast    ),
    .o_m_axis_tvalid         ( Video_0_Bayer10_Tvalid   ),
    .o_m_axis_tdata          ( Video_0_Bayer10_Tdata    )
);

MIPI_Bayer_Convert_40Bit_2_10Bit  MIPI_Bayer_Convert_40Bit_2_10Bit_1 (
    .i_clk                   ( i_clk                  ),

    .o_s_axis_tready         ( Video_1_RAW40_Tready   ),
    .i_s_axis_tuser          ( Video_1_RAW40_Tuser    ),
    .i_s_axis_tlast          ( Video_1_RAW40_Tlast    ),
    .i_s_axis_tvalid         ( Video_1_RAW40_Tvalid   ),
    .i_s_axis_tdata          ( Video_1_RAW40_Tdata    ),

    .i_m_axis_tready         ( Video_1_Bayer10_Tready   ),
    .o_m_axis_tuser          ( Video_1_Bayer10_Tuser    ),
    .o_m_axis_tlast          ( Video_1_Bayer10_Tlast    ),
    .o_m_axis_tvalid         ( Video_1_Bayer10_Tvalid   ),
    .o_m_axis_tdata          ( Video_1_Bayer10_Tdata    )
);
/************************************************************************************
            Interface AXIS_DVP
************************************************************************************/
(* mark_debug = "TRUE" *)logic           DVP_Bayer_0_VS  ;
(* mark_debug = "TRUE" *)logic           DVP_Bayer_0_HS  ;
(* mark_debug = "TRUE" *)logic [7:0]     DVP_Bayer_0_Data;

(* mark_debug = "TRUE" *)logic           DVP_Bayer_1_VS;
(* mark_debug = "TRUE" *)logic           DVP_Bayer_1_HS;
(* mark_debug = "TRUE" *)logic [7:0]     DVP_Bayer_1_Data;

MIPI_AXI_To_DVP #(
    .Pra_Resolution_Width ( Pra_Resolution_Width ),
    .Pra_Resolution_Heigh ( Pra_Resolution_Heigh ))
MIPI_AXI_To_DVP_0 (
    .i_clk                   ( i_clk                   ),

    .o_s_axis_video_tready   ( Video_0_Bayer10_Tready       ),
    .i_s_axis_video_tuser    ( Video_0_Bayer10_Tuser        ),
    .i_s_axis_video_tlast    ( Video_0_Bayer10_Tlast        ),
    .i_s_axis_video_tvalid   ( Video_0_Bayer10_Tvalid       ),
    .i_s_axis_video_tdata    ( Video_0_Bayer10_Tdata[9:2]   ),

    .o_dvp_vs                ( DVP_Bayer_0_VS               ),
    .o_dvp_hs                ( DVP_Bayer_0_HS               ),
    .o_dvp_data              ( DVP_Bayer_0_Data             )
);

MIPI_AXI_To_DVP #(
    .Pra_Resolution_Width ( Pra_Resolution_Width ),
    .Pra_Resolution_Heigh ( Pra_Resolution_Heigh ))
MIPI_AXI_To_DVP_1 (
    .i_clk                   ( i_clk                   ),

    .o_s_axis_video_tready   ( Video_1_Bayer10_Tready       ),
    .i_s_axis_video_tuser    ( Video_1_Bayer10_Tuser        ),
    .i_s_axis_video_tlast    ( Video_1_Bayer10_Tlast        ),
    .i_s_axis_video_tvalid   ( Video_1_Bayer10_Tvalid       ),
    .i_s_axis_video_tdata    ( Video_1_Bayer10_Tdata[9:2]   ),

    .o_dvp_vs                ( DVP_Bayer_1_VS               ),
    .o_dvp_hs                ( DVP_Bayer_1_HS               ),
    .o_dvp_data              ( DVP_Bayer_1_Data             )
);

assign o_image_bayer_0.image_vs=DVP_Bayer_0_VS;
assign o_image_bayer_0.image_hs=DVP_Bayer_0_HS;
assign o_image_bayer_0.image_data=DVP_Bayer_0_Data;

assign o_image_bayer_1.image_vs=DVP_Bayer_1_VS;
assign o_image_bayer_1.image_hs=DVP_Bayer_1_HS;
assign o_image_bayer_1.image_data=DVP_Bayer_1_Data;

endmodule
