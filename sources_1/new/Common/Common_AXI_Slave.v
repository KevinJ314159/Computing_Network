/************************************************************************************
 Company: 			
 Author: 			han
 Author Email:		sciencefuture@163.com
 Create Date:    	2018-09-03
 Module Name:    	
 HDL Type:        Verilog HDL
 Description: 
	
	2018-10-22
	fix line 154 "o_axi_tx_read_en"
	
 Revision:V1.0
	
 Additional Comments: 

************************************************************************************/

module Common_AXI_Slave(
    input                   i_clk,
    input                   i_rst_n,
    
    input                   i_ready,    
	 output                  o_ready,
        
    input  [31:0]           i_axi_length,
    input                   i_axi_tx_tready,
    output [3:0]            o_axi_tx_tkeep,
    output                  o_axi_tx_tvalid,
    output                  o_axi_tx_tlast,
	 
	 output 			          o_axi_tx_read_en,
	 output [31:0]           o_axi_tx_read_address
    );

/*************************************************************************
                   
**************************************************************************/

wire Ready_Wire;
reg [1:0] Ready_Reg;

assign Ready_Wire=Ready_Reg[0] & (~Ready_Reg[1]);//rising edge
assign o_ready=Ready_Wire;

always @(posedge i_clk or negedge i_rst_n)
begin
	if (!i_rst_n)
		begin
			Ready_Reg<=2'd0;
		end 
	else
		begin
			Ready_Reg[0]<=i_ready;
			Ready_Reg[1]<=Ready_Reg[0];
		end
end



reg [31:0] Counter_Reg;
reg [7:0] State_AXI_Valid_Reg;
reg [7:0] State_AXI_Valid_Temp_Reg;

parameter Pra_AXI_Valid_Idle    =8'd0;
parameter Pra_AXI_Valid_Ready   =8'd1;
parameter Pra_AXI_Valid_Doing   =8'd2;
parameter Pra_AXI_Valid_Done    =8'd3;


always @(posedge i_clk or negedge i_rst_n)
begin
	if (!i_rst_n)
		begin
			Counter_Reg<=32'd0;
			State_AXI_Valid_Reg<=Pra_AXI_Valid_Idle;
		end 
	else
		begin
			case(State_AXI_Valid_Reg)
			Pra_AXI_Valid_Idle:
				 begin
					  if(Ready_Wire)
							begin
								 Counter_Reg<=32'd0;
								 State_AXI_Valid_Reg<=Pra_AXI_Valid_Ready;
							end
					  else
							begin
								 Counter_Reg<=32'd0;
								 State_AXI_Valid_Reg<=Pra_AXI_Valid_Idle;
							end
				 end
			Pra_AXI_Valid_Ready:
				 begin
					  Counter_Reg<=32'd0;
					  State_AXI_Valid_Reg<=Pra_AXI_Valid_Doing;
				 end
			Pra_AXI_Valid_Doing:
				 begin
					  if(i_axi_tx_tready)
							begin
								 if(Counter_Reg>=(i_axi_length))
									  begin
											Counter_Reg<=32'd0;
											State_AXI_Valid_Reg<=Pra_AXI_Valid_Done;
									  end
								 else
									  begin
											Counter_Reg<=Counter_Reg+32'd1;
											State_AXI_Valid_Reg<=Pra_AXI_Valid_Doing;
									  end
							end
					  else
							begin
								 Counter_Reg<=Counter_Reg;
								 State_AXI_Valid_Reg<=Pra_AXI_Valid_Doing;
							end
				 end
			Pra_AXI_Valid_Done:
				 begin
					  Counter_Reg<=32'd0;
					  State_AXI_Valid_Reg<=Pra_AXI_Valid_Idle;
				 end
			default:
				 begin
					  Counter_Reg<=32'd0;
					  State_AXI_Valid_Reg<=Pra_AXI_Valid_Idle;
				 end
			endcase
	  end
end


always @(posedge i_clk or negedge i_rst_n)
begin
	if (!i_rst_n)
		begin
			State_AXI_Valid_Temp_Reg<=Pra_AXI_Valid_Idle;
		end 
	else
		begin
			State_AXI_Valid_Temp_Reg<=State_AXI_Valid_Reg;
		end
end



assign o_axi_tx_tkeep=4'hf;
assign o_axi_tx_tvalid=((Counter_Reg>=8'd1) && (Counter_Reg<=i_axi_length) && (State_AXI_Valid_Temp_Reg==Pra_AXI_Valid_Doing)) ? i_axi_tx_tready : 1'b0;
assign o_axi_tx_tlast=((Counter_Reg==i_axi_length) && (State_AXI_Valid_Temp_Reg==Pra_AXI_Valid_Doing)) ? i_axi_tx_tready : 1'b0;

//assign o_axi_tx_read_en=(State_AXI_Valid_Reg==Pra_AXI_Valid_Doing) ? i_axi_tx_tready : 1'b0;
assign o_axi_tx_read_en=((State_AXI_Valid_Reg==Pra_AXI_Valid_Doing) && (Counter_Reg<i_axi_length))  ? i_axi_tx_tready : 1'b0;

assign o_axi_tx_read_address=Counter_Reg;


endmodule
