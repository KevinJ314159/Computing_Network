/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-06-12
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    2022-07-28
        1 : add "o_out_buffer_last"
        2 : "i_fifo_write_last" this signal don't have to use by now, it may need in the future when has a bug to fix
    2023-07-05
        update to V3
        
 Additional Comments: 

************************************************************************************/
module SFP_TX_Buffer(
    input                 i_clk,

    output                o_fifo_write_ready,
    input                 i_fifo_write_ready_ack,
    input                 i_fifo_write_en,
    input                 i_fifo_write_last,
    input [31:0]          i_fifo_write_data,

    output [31:0]         o_s_axi_tx_tdata,
    output [3:0]          o_s_axi_tx_tkeep,
    output                o_s_axi_tx_tvalid,
    output                o_s_axi_tx_tlast,
    input                 i_s_axi_tx_tready
    );


parameter  Pra_Block_Package_Size = 1024;//unit is 8bit

localparam Pra_Block_Package_Size_8Bit = Pra_Block_Package_Size;
localparam Pra_Block_Package_Size_16Bit = Pra_Block_Package_Size>>1;
localparam Pra_Block_Package_Size_32Bit = Pra_Block_Package_Size>>2;
localparam Pra_Block_Package_Size_64Bit = Pra_Block_Package_Size>>3;
localparam Pra_Block_Package_Size_128Bit = Pra_Block_Package_Size>>4;
localparam Pra_Block_Package_Size_256Bit = Pra_Block_Package_Size>>5;
localparam Pra_Block_Package_Size_512Bit = Pra_Block_Package_Size>>6;

/*************************************************************************
        
**************************************************************************/

logic [11:0] Read_Count;
logic [11:0] Write_Count;
assign o_fifo_write_ready=Write_Count<=Pra_Block_Package_Size_32Bit ? 1'b1 : 1'b0;

/*************************************************************************
        IP and Read data from FIFO
**************************************************************************/

logic AXI_TX_Valid;
logic AXI_TX_Last;
logic [31:0] AXI_TX_Data;

logic FIFO_Reset;
assign FIFO_Reset=0;
// assign FIFO_Reset=AXI_TX_Last;


FIFO_32_32_4096_FWFT FIFO_32_32_4096_FWFT (
  .rst(FIFO_Reset),                      // input wire rst
  .wr_clk(i_clk),                // input wire wr_clk
  .rd_clk(i_clk),                // input wire rd_clk

  .din(i_fifo_write_data),                      // input wire [31 : 0] din
  .wr_en(i_fifo_write_en),                  // input wire wr_en
  .rd_en(AXI_TX_Valid),                  // input wire rd_en
  .dout(AXI_TX_Data),                    // output wire [31 : 0] dout
  .full(FIFO_Full),                    // output wire full
  .empty(FIFO_Empty),                  // output wire empty

  .rd_data_count(Read_Count),  // output wire [11 : 0] rd_data_count
  .wr_data_count(Write_Count),  // output wire [11 : 0] wr_data_count
  .wr_rst_busy(FIFO_WR_Busy),      // output wire wr_rst_busy
  .rd_rst_busy(FIFO_RD_Busy)      // output wire rd_rst_busy
);


Common_AXI_TX  u_Common_AXI_TX (
    .i_clk                   ( i_clk                ),
    .i_axi_tx_start          ( i_fifo_write_last       ),
    .i_axi_tx_length         ( Pra_Block_Package_Size_32Bit      ),
    .i_axi_tx_tready         ( i_s_axi_tx_tready      ),

    .o_axi_tx_start_ack      (    ),
    .o_axi_tx_tvalid         ( AXI_TX_Valid      ),
    .o_axi_tx_tlast          ( AXI_TX_Last       ),
    .o_axi_tx_counter        (      )
);

assign o_s_axi_tx_tdata=AXI_TX_Data;
assign o_s_axi_tx_tvalid= AXI_TX_Valid;
assign o_s_axi_tx_tlast=AXI_TX_Last;

endmodule
