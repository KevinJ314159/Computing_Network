/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-01-26
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    2021-09-15
        add delays after output "o_en_done" signals to make sure
        change the module output en to noblocking timing
     2021-12-13
        rename the moodule
        
 Revision:V2.0

 Additional Comments: 

************************************************************************************/


module Common_Ready_By_Counter(
    input                    i_clk,
    input                    i_rst_n,
    
    input        [31:0]        i_counter,
    input        [31:0]        i_en_length,
    
    output                    o_en_done,
    output        [31:0]        o_en_counter,
    output                    o_en
    );

localparam Pra_Wait_Time = 2;

/*************************************************************************
                
**************************************************************************/
localparam Pra_Ready_Idle   =8'd0;
localparam Pra_Ready_OK     =8'd1;
localparam Pra_Ready_Doing  =8'd2;
localparam Pra_Ready_Done   =8'd3;
localparam Pra_Ready_Wait   =8'd4;

reg En_Reg;
reg Ready_Done_Reg;
reg [7:0] State_Ready_Reg;
reg [31:0] Counter_Update_Reg;

always @(posedge i_clk or negedge i_rst_n)
begin
    if (!i_rst_n)
        begin
            State_Ready_Reg<=Pra_Ready_Idle;
            Counter_Update_Reg<=32'd0;
            En_Reg<=0;
            Ready_Done_Reg<=0;
        end 
    else
        begin
          case(State_Ready_Reg)
          Pra_Ready_Idle:
          begin
              if(i_counter>=i_en_length)
                  begin
                      State_Ready_Reg<=Pra_Ready_OK;
                      Counter_Update_Reg<=32'd0;
                      En_Reg<=0;
                      Ready_Done_Reg<=0;
                  end
               else
                  begin
                      State_Ready_Reg<=Pra_Ready_Idle;
                      Counter_Update_Reg<=32'd0;
                      En_Reg<=0;
                      Ready_Done_Reg<=0;
                  end
          end
          Pra_Ready_OK:
          begin
               State_Ready_Reg<=Pra_Ready_Doing;
               Counter_Update_Reg<=32'd0;
               En_Reg<=1;
               Ready_Done_Reg<=0;
          end
          Pra_Ready_Doing:
          begin
              if(Counter_Update_Reg>=i_en_length-32'd1)
                  begin
                      State_Ready_Reg<=Pra_Ready_Done;
                      Counter_Update_Reg<=32'd0;
                      En_Reg<=0;
                      Ready_Done_Reg<=1;
                  end
               else
                  begin
                      State_Ready_Reg<=Pra_Ready_Doing;
                      Counter_Update_Reg<=Counter_Update_Reg+32'd1;
                      En_Reg<=1;
                      Ready_Done_Reg<=0;
                  end
          end    
          Pra_Ready_Done:
          begin
               State_Ready_Reg<=Pra_Ready_Idle;
               Counter_Update_Reg<=32'd0;
               En_Reg<=0;
               Ready_Done_Reg<=0;
          end
        //   Pra_Ready_Wait:
        //   begin
        //       if(Counter_Update_Reg==Pra_Wait_Time)
        //       begin
        //         State_Ready_Reg<=Pra_Ready_Idle;
        //         Counter_Update_Reg<=32'd0;
        //         En_Reg<=0;
        //         Ready_Done_Reg<=0;
        //       end
        //       else
        //       begin
        //         State_Ready_Reg<=Pra_Ready_Wait;
        //         Counter_Update_Reg<=Counter_Update_Reg+32'd1;
        //         En_Reg<=0;
        //         Ready_Done_Reg<=0;
        //       end
        //   end
          default:
          begin
               State_Ready_Reg<=Pra_Ready_Idle;
               Counter_Update_Reg<=32'd0;
               En_Reg<=0;
               Ready_Done_Reg<=0;
          end
          endcase
        end
end


// assign o_en=State_Ready_Reg==Pra_Ready_Doing ? 1'b1 : 1'b0;
// assign o_en_done=State_Ready_Reg==Pra_Ready_Done ? 1'b1 : 1'b0;
assign o_en=En_Reg;
assign o_en_done=Ready_Done_Reg;
assign o_en_counter=Counter_Update_Reg;

endmodule
