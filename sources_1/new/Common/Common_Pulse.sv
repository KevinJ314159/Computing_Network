/************************************************************************************
 Company:           
 Author:            han
 Author Email:      sciencefuture@163.com
 Create Date:       2022-07-18
 Module Name:       
 HDL Type:        Verilog HDL
 Description: 
    
Revision:V2.0

 Additional Comments: 

************************************************************************************/


module Common_Pulse(
    input           i_clk,
    
    input           i_ready,
    input [31:0]    i_en_length,
    
    output          o_en
    );

logic [31:0] Counter=0;
typedef enum {
    Pra_Idle,
    Pra_Doing
} Pra_State_Pulse;

Pra_State_Pulse State_Pulse=Pra_Idle;

always @(posedge i_clk)
begin
    case(State_Pulse)
    Pra_Idle:
    begin
        if(i_ready)
        begin
            State_Pulse<=Pra_Doing;
            Counter<=0;
        end
        else
        begin
            State_Pulse<=Pra_Idle;
            Counter<=0;
        end
    end
    Pra_Doing:
    begin
        if(Counter==i_en_length-1)
        begin
            State_Pulse<=Pra_Idle;
            Counter<=0;
        end
        else
        begin
            State_Pulse<=Pra_Doing;
            Counter<=Counter+1;
        end
    end
    default:
    begin
        State_Pulse<=Pra_Idle;
        Counter<=0;
    end
    endcase
end

assign o_en=State_Pulse==Pra_Doing ? 1'b1 : 1'b0;


endmodule
