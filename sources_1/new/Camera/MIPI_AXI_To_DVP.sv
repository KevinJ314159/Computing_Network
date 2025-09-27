/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-07-04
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

module MIPI_AXI_To_DVP(
    input                i_clk,

    output               o_s_axis_video_tready,
    input                i_s_axis_video_tuser,
    input                i_s_axis_video_tlast,
    input                i_s_axis_video_tvalid,
    input    [7:0]       i_s_axis_video_tdata,

    output               o_dvp_vs,
    output               o_dvp_hs,
    output   [7:0]       o_dvp_data
    );


parameter Pra_Resolution_Width      =640;
parameter Pra_Resolution_Heigh      =480;


logic           FIFO_Read_En;
logic [7:0]     FIFO_Read_Data;

logic           FIFO_Full;
logic           FIFO_Empty;
logic           FIFO_WR_Busy;
logic           FIFO_RD_Busy;
logic   [10:0]  FIFO_Read_Count;
logic   [10:0]  FIFO_Write_Count;

logic           FIFO_Resset;


logic Frame_Start;
logic Frame_End=0;

/*************************************************************************
                   Frame start and Frame end check
**************************************************************************/
typedef enum {
    Pra_Idle,
    Pra_AXI_Frame_Start,
    Pra_AXI_Frame_Doing,
    Pra_AXI_Frame_Last,
    Pra_DVP_Frame_Last
} Pra_State_AXI_Frame;

Pra_State_AXI_Frame State_AXI_Frame=Pra_Idle;
logic [15:0] Counter_Line_Number;


always @(posedge i_clk)
begin
    case(State_AXI_Frame)
    Pra_Idle:
    begin
        if(i_s_axis_video_tuser&i_s_axis_video_tvalid)
        begin
            State_AXI_Frame<=Pra_AXI_Frame_Start;
            Counter_Line_Number<=0;
        end
        else
        begin
            State_AXI_Frame<=Pra_Idle;
            Counter_Line_Number<=0;
        end
    end
    Pra_AXI_Frame_Start:
    begin
        State_AXI_Frame<=Pra_AXI_Frame_Doing;
    end
    Pra_AXI_Frame_Doing:
    begin
        if(i_s_axis_video_tlast&i_s_axis_video_tvalid)
        begin
            if(Counter_Line_Number==Pra_Resolution_Heigh-1)//the last line of a frame
            begin
                State_AXI_Frame<=Pra_AXI_Frame_Last;
                Counter_Line_Number<=0;
            end
            else
            begin
                State_AXI_Frame<=Pra_AXI_Frame_Doing;
                Counter_Line_Number<=Counter_Line_Number+1;
            end
        end
        else
        begin
            State_AXI_Frame<=Pra_AXI_Frame_Doing;
            Counter_Line_Number<=Counter_Line_Number;
        end
    end
    Pra_AXI_Frame_Last:
    begin
        if(FIFO_Read_En==0)
        begin
            State_AXI_Frame<=Pra_DVP_Frame_Last;
        end
        else
        begin
            State_AXI_Frame<=Pra_AXI_Frame_Last;
        end
    end
    Pra_DVP_Frame_Last:
    begin
        State_AXI_Frame<=Pra_Idle;
        Counter_Line_Number<=0;
    end
    default:
    begin
        State_AXI_Frame<=Pra_Idle;
        Counter_Line_Number<=0;
    end
    endcase
end


/*************************************************************************
                   DVP_HS_Ready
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
                   FIFO
**************************************************************************/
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
                   Output
**************************************************************************/
logic DVP_VS_Temp=0;

always @(posedge i_clk)
begin
    if(State_AXI_Frame==Pra_AXI_Frame_Start)
    begin
        DVP_VS_Temp<=1;
    end
    else if(State_AXI_Frame==Pra_DVP_Frame_Last)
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

/*************************************************************************
                   Reset the FIFO after the frame is done
**************************************************************************/

Common_Edge_Falling  u_Common_Edge_Falling (
    .i_clk                   ( i_clk      ),
    .i_signal                ( DVP_VS   ),

    .o_falling               ( FIFO_Resset   )
);


endmodule