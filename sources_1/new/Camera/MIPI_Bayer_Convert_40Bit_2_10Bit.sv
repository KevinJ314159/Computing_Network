/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-07-04
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    1:40bits to 10bits convert for CSI_MIPI interface 

 Additional Comments: 

************************************************************************************/

module MIPI_Bayer_Convert_40Bit_2_10Bit (
    input                           i_clk,

    output                          o_s_axis_tready,
    input                           i_s_axis_tuser,
    input                           i_s_axis_tlast,
    input                           i_s_axis_tvalid,
    input[39:0]                     i_s_axis_tdata,
    
    input                           i_m_axis_tready,
    output                          o_m_axis_tuser,
    output                          o_m_axis_tlast,
    output                          o_m_axis_tvalid,
    output[9:0]                     o_m_axis_tdata
    );

assign o_s_axis_tready=1'b1;

logic FIFO_Reset=0;

logic FIFO_WR_Busy;
logic FIFO_RD_Busy;
logic [8 : 0]FIFO_WR_Count;
logic [10 : 0]FIFO_RD_Count;
logic FIFO_Full;
logic FIFO_Empty;

logic FIFO_Write_En;
logic [47:0] FIFO_Write_Data;

assign FIFO_Write_En=i_s_axis_tvalid;
assign FIFO_Write_Data={i_s_axis_tuser,1'b0,i_s_axis_tdata[39:30],
                        2'b00,i_s_axis_tdata[29:20],
                        2'b00,i_s_axis_tdata[19:10],
                        1'b0,i_s_axis_tlast,i_s_axis_tdata[9:0]};
logic FIFO_Read_En;
logic [11:0] FIFO_Read_Data;

assign FIFO_Read_En=~FIFO_Empty;

FIFO_48_12_FWFT FIFO_48_12_FWFT (
  .rst(FIFO_Reset),                      // input wire rst
  .wr_clk(i_clk),                // input wire wr_clk
  .rd_clk(i_clk),                // input wire rd_clk
  .din(FIFO_Write_Data),                      // input wire [47 : 0] din
  .wr_en(FIFO_Write_En),                  // input wire wr_en

  .rd_en(FIFO_Read_En),                  // input wire rd_en
  .dout(FIFO_Read_Data),                    // output wire [11 : 0] dout
  .full(FIFO_Full),                    // output wire full
  .empty(FIFO_Empty),                  // output wire empty
  .rd_data_count(FIFO_RD_Count),  // output wire [10 : 0] rd_data_count
  .wr_data_count(FIFO_WR_Count),  // output wire [8 : 0] wr_data_count
  .wr_rst_busy(FIFO_WR_Busy),      // output wire wr_rst_busy
  .rd_rst_busy(FIFO_RD_Busy)      // output wire rd_rst_busy
);

logic       AXI_Tuser;
logic       AXI_Tlast;
logic       AXI_Tvalid;
logic [9:0] AXI_Tdata;

always_ff @(posedge i_clk)
begin
    AXI_Tuser<=FIFO_Read_Data[11]&FIFO_Read_En;
    AXI_Tlast<=FIFO_Read_Data[10]&FIFO_Read_En;
    AXI_Tvalid<=FIFO_Read_En;
    AXI_Tdata<=FIFO_Read_Data[9:0];
end

assign o_m_axis_tvalid=AXI_Tvalid;
assign o_m_axis_tuser=AXI_Tuser;
assign o_m_axis_tlast=AXI_Tlast;
assign o_m_axis_tdata=AXI_Tdata;


endmodule
