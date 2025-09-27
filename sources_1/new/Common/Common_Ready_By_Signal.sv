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
        rename the module
    
    2022-07-26
        delete i_rst_n
    2022-07-29
        add "o_last" signal
        time up "o_en_counter" and "o_en"
    2023-06-14
    update to Computing_Network_V3
        
Revision:V2.0

 Additional Comments: 

************************************************************************************/


module Common_Ready_By_Signal(
    input                    i_clk,
    
    input                    i_ready,
    input        [31:0]      i_en_length,
    
    output                   o_en_done,//one clock delay to "o_last"
    output       [31:0]      o_en_counter,//value strart from 0,
    output                   o_en,
    output                   o_last
    );


/*************************************************************************
                
**************************************************************************/
localparam Pra_Ready_Idle   =8'd0;
localparam Pra_Ready_OK     =8'd1;
localparam Pra_Ready_Doing  =8'd2;
localparam Pra_Ready_Done   =8'd3;
localparam Pra_Ready_Wait_0 =8'd4;
localparam Pra_Ready_Wait_1 =8'd5;

logic En=0;
logic Last=0;
logic Ready_Done=0;
logic [7:0] State_Ready=Pra_Ready_Idle;
logic [31:0] Counter_Update=0;
logic [31:0] Length;

always @(posedge i_clk)
begin
    case(State_Ready)
    Pra_Ready_Idle:
    begin
        if(i_ready)
        begin
            State_Ready<=Pra_Ready_Doing;
            Counter_Update<=32'd0;
            En<=0;
            Last<=0;
            Ready_Done<=0;
            Length<=i_en_length;
        end
        else
        begin
            State_Ready<=Pra_Ready_Idle;
            Counter_Update<=32'd0;
            En<=0;
            Last<=0;
            Ready_Done<=0;
            Length<=Length;
        end
    end
    // Pra_Ready_OK:
    // begin
    //     State_Ready<=Pra_Ready_Doing;
    //     Counter_Update<=32'd0;
    //     En<=0;
    //     Last<=0;
    //     Ready_Done<=0;
    //     Length<=Length;
    // end
    Pra_Ready_Doing:
    begin
        if(Counter_Update>=Length-32'd1)
        begin
            State_Ready<=Pra_Ready_Done;
            Counter_Update<=32'd0;
            En<=1;
            Last<=1;
            Ready_Done<=0;
        end
        else
        begin
            State_Ready<=Pra_Ready_Doing;
            Counter_Update<=Counter_Update+32'd1;
            En<=1;
            Last<=0;
            Ready_Done<=0;
        end
        Length<=Length;
    end    
    Pra_Ready_Done:
    begin
        State_Ready<=Pra_Ready_Wait_0;
        Counter_Update<=32'd0;
        En<=0;
        Last<=0;
        Ready_Done<=1;
        Length<=Length;
    end
    Pra_Ready_Wait_0:
    begin
        State_Ready<=Pra_Ready_Wait_1;
        Counter_Update<=32'd0;
        En<=0;
        Last<=0;
        Ready_Done<=0;
        Length<=Length;
    end
    Pra_Ready_Wait_1:
    begin
        State_Ready<=Pra_Ready_Idle;
        Counter_Update<=32'd0;
        En<=0;
        Last<=0;
        Ready_Done<=0;
        Length<=Length;
    end
    default:
    begin
        State_Ready<=Pra_Ready_Idle;
        Counter_Update<=32'd0;
        En<=0;
        Last<=0;
        Ready_Done<=0;
        Length<=Length;
    end
    endcase
end




logic [31:0] Counter=0;

always @(posedge i_clk)
begin
    Counter<=Counter_Update;
end


assign o_en=En;
assign o_last=Last;
assign o_en_done=Ready_Done;
assign o_en_counter=Counter;



endmodule
