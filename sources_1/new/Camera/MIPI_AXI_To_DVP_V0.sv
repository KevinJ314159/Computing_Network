/************************************************************************************
 Company:             
 Author:             han
 Author Email:        sciencefuture@163.com
 Create Date:        2022-07-21
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    m_axis_video_treadyI视频输入准备信号
    m_axis_video_tuserO视频输出的帧开始
    m_axis_video_tlastO视频输出行结尾
    m_axis_video_tvalidO视频输出数据有效
    m_axis_video_tdataO视频输出数据

 Additional Comments: 

************************************************************************************/

module MIPI_AXI_To_DVP_V0(
    input                i_clk,

    output               o_s_axis_video_tready,
    input                i_s_axis_video_tuser,
    input                i_s_axis_video_tlast,
    input                i_s_axis_video_tvalid,
    input[7:0]           i_s_axis_video_tdata,

    output               o_dvp_vs,
    output               o_dvp_hs,
    output    [7:0]      o_dvp_data

    );


parameter Pra_Resolution_Width      =640;
parameter Pra_Resolution_Heigh      =480;


/*************************************************************************
                   Frame start and Frame end check
**************************************************************************/
logic Frame_Start;
logic Frame_End=0;
logic [15:0] Counter_Line_Number;

assign o_s_axis_video_tready=1'b1;
assign Frame_Start=i_s_axis_video_tuser&i_s_axis_video_tvalid;

always @(posedge i_clk)
begin
    if(i_s_axis_video_tuser&i_s_axis_video_tvalid)
    begin
        Frame_End<=0;
        Counter_Line_Number<=0;
    end
    else if(i_s_axis_video_tlast&i_s_axis_video_tvalid)
    begin
        if(Counter_Line_Number==Pra_Resolution_Heigh-1)//the last line of a frame
        begin
            Frame_End<=1;
            Counter_Line_Number<=0;
        end
        else
        begin
            Frame_End<=0;
            Counter_Line_Number<=Counter_Line_Number+1;
        end
    end
    else
    begin
        Frame_End<=0;
        Counter_Line_Number<=Counter_Line_Number;
    end
end

/*************************************************************************
                   FIFO
**************************************************************************/

logic           FIFO_Read_En;
logic [7:0]     FIFO_Read_Data;

logic           FIFO_Full;
logic           FIFO_Empty;
logic           FIFO_WR_Busy;
logic           FIFO_RD_Busy;
logic   [10:0]  FIFO_Read_Count;
logic   [10:0]  FIFO_Write_Count;

logic FIFO_Resset;

FIFO_8_8_2048_FWFT FIFO_8_8_2048_FWFT (
.rst(FIFO_Resset),                      // input wire rst
.wr_clk(i_clk),                // input wire wr_clk
.rd_clk(i_clk),                // input wire rd_clk

.wr_en(i_s_axis_video_tvalid),                  // input wire wr_en
.din(i_s_axis_video_tdata),                      // input wire [7 : 0] din
.rd_en(FIFO_Read_En),                  // input wire rd_en
.dout(FIFO_Read_Data),                    // output wire [7 : 0] dout

.full(FIFO_Full),                    // output wire full
.empty(FIFO_Empty),                  // output wire empty
.rd_data_count(FIFO_Read_Count),  // output wire [10 : 0] rd_data_count
.wr_data_count(FIFO_Write_Count),  // output wire [10 : 0] wr_data_count
.wr_rst_busy(FIFO_WR_Busy),      // output wire wr_rst_busy
.rd_rst_busy(FIFO_RD_Busy)      // output wire rd_rst_busy
);


/*************************************************************************
                   FIFO
**************************************************************************/

logic DVP_HS_Ready;
assign DVP_HS_Ready=i_s_axis_video_tlast&i_s_axis_video_tvalid;

Common_Pulse  u_Common_Pulse (
    .i_clk                   ( i_clk         ),
    .i_ready                 ( DVP_HS_Ready       ),
    .i_en_length             ( Pra_Resolution_Width   ),

    .o_en                    ( FIFO_Read_En          )
);



/*************************************************************************
                   Output
**************************************************************************/

logic DVP_Frame=0;
always @(posedge i_clk)
begin
    if(Frame_Start)
    begin
        DVP_Frame<=1;
    end
    else if(Frame_End)
    begin
        DVP_Frame<=0;
    end
    else
    begin
        DVP_Frame<=DVP_Frame;
    end
end

logic DVP_VS_Temp=0;

always @(posedge i_clk)
begin
    if(Frame_Start)
    begin
        DVP_VS_Temp<=1;
    end
    else if(DVP_Frame==0 && FIFO_Empty==1)
    begin
        DVP_VS_Temp<=0;
    end
    else
    begin
        DVP_VS_Temp<=DVP_VS_Temp;
    end
end


logic DVP_VS=0;
logic DVP_HS=0;
logic [7:0] DVP_Data=0;
always @(posedge i_clk)
begin
    DVP_VS<=DVP_VS_Temp;
    DVP_HS<=FIFO_Read_En;
    DVP_Data<=FIFO_Read_Data;
end

assign o_dvp_vs=DVP_VS;
assign o_dvp_hs=DVP_HS;
assign o_dvp_data=DVP_Data;


Common_Edge_Falling  u_Common_Edge_Falling (
    .i_clk                   ( i_clk      ),
    .i_signal                ( DVP_VS   ),

    .o_falling               ( FIFO_Resset   )
);


endmodule