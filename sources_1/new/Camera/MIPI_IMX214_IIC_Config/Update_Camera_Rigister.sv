/************************************************************************************
 Company: 			
 Author: 			han
 Author Email:		sciencefuture@163.com
 Create Date:    	2021-10-120
 Module Name:    	
 HDL Type:        Verilog HDL
 Description: 
	
    just for focal length
	
 Additional Comments: 

************************************************************************************/

module Update_Camera_Rigister(
    input               i_clk,
    input               i_rst_n,

    input [31:0]        i_value,

    input               i_config_ready_ack,
    output              o_config_ready,
    output [15:0]       o_config_value
    );



reg [31:0] Value_Temp_0_Reg;
reg [31:0] Value_Temp_1_Reg;
reg [31:0] Value_Temp_2_Reg;


always @(posedge i_clk or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Value_Temp_0_Reg<=0;
        Value_Temp_1_Reg<=0;
        Value_Temp_2_Reg<=0;
    end 
    else
    begin
        Value_Temp_0_Reg<=i_value;
        Value_Temp_1_Reg<=Value_Temp_0_Reg;
        Value_Temp_2_Reg<=Value_Temp_1_Reg;
    end
end


// (* mark_debug = "TRUE" *)reg [7:0] State_Update_Valid_Reg;
// (* mark_debug = "TRUE" *)reg [31:0] Config_Value_Reg;
// (* mark_debug = "TRUE" *)reg Update_Valid_Reg;

reg [7:0] State_Update_Valid_Reg;
reg [31:0] Config_Value_Reg;
reg Update_Valid_Reg;

localparam Pra_Update_Valid_Idle    = 8'd0;
localparam Pra_Update_Valid_Ack     = 8'd1;
localparam Pra_Update_Valid_Valid   = 8'd2;


always @(posedge i_clk or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Update_Valid_Reg<=0;
        Config_Value_Reg<=0;
    end 
    else if(Value_Temp_2_Reg!=Value_Temp_1_Reg)
    begin
        Update_Valid_Reg<=1;
        Config_Value_Reg<=i_value;
    end
    else
    begin
        Update_Valid_Reg<=0;
        Config_Value_Reg<=Config_Value_Reg;
    end
end



always @(posedge i_clk or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        State_Update_Valid_Reg<=Pra_Update_Valid_Idle;
    end 
    else
    begin
        case (State_Update_Valid_Reg)
        Pra_Update_Valid_Idle: 
        begin
            if(Update_Valid_Reg)
            begin
                State_Update_Valid_Reg<=Pra_Update_Valid_Valid;
            end
            else
            begin
                State_Update_Valid_Reg<=Pra_Update_Valid_Idle;
            end
        end
        Pra_Update_Valid_Valid: 
        begin
            if(i_config_ready_ack)
            begin
                State_Update_Valid_Reg<=Pra_Update_Valid_Ack;
            end
            else
            begin
                State_Update_Valid_Reg<=Pra_Update_Valid_Valid;
            end
        end
        Pra_Update_Valid_Ack: 
        begin
            State_Update_Valid_Reg<=Pra_Update_Valid_Idle;
        end
        default: 
        begin
            State_Update_Valid_Reg<=Pra_Update_Valid_Idle;
        end
        endcase
    end
end

assign o_config_ready=State_Update_Valid_Reg==Pra_Update_Valid_Valid ? 1'b1 : 1'b0;
assign o_config_value=Config_Value_Reg[15:0];





endmodule
