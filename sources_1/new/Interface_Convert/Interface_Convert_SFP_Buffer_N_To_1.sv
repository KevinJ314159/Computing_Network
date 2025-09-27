/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-12-08
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    2022-07-28
        1 : delete i_rst_n
        2 : support 8 channels
        3 : add "Pra_Multiple_Transfer_Done" after "Pra_Multiple_Transfer_Wait" state
    2022-07-28
        1 : add "o_out_buffer_last"
    2023-07-06
        change module name to "Interface_Convert_SFP_Buffer_N_To_1" from "Interface_Convert_Write_SFP_TX_Mux"

 Additional Comments: 

************************************************************************************/

module Interface_Convert_SFP_Buffer_N_To_1(
    input           i_clk,

    input           i_in_buffer_0_ready,
    output          o_in_buffer_0_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_0_read_en,
    input[31:0]     i_in_buffer_0_read_data,

    input           i_in_buffer_1_ready,
    output          o_in_buffer_1_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_1_read_en,
    input[31:0]     i_in_buffer_1_read_data,

    input           i_in_buffer_2_ready,
    output          o_in_buffer_2_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_2_read_en,
    input[31:0]     i_in_buffer_2_read_data,

    input           i_in_buffer_3_ready,
    output          o_in_buffer_3_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_3_read_en,
    input[31:0]     i_in_buffer_3_read_data,

    input           i_in_buffer_4_ready,
    output          o_in_buffer_4_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_4_read_en,
    input[31:0]     i_in_buffer_4_read_data,

    input           i_in_buffer_5_ready,
    output          o_in_buffer_5_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_5_read_en,
    input[31:0]     i_in_buffer_5_read_data,

    input           i_in_buffer_6_ready,
    output          o_in_buffer_6_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_6_read_en,
    input[31:0]     i_in_buffer_6_read_data,

    input           i_in_buffer_7_ready,
    output          o_in_buffer_7_ready_done_ack,//when it's done, valid this signal
    output          o_in_buffer_7_read_en,
    input[31:0]     i_in_buffer_7_read_data,


    input           i_out_buffer_ready,
    output          o_out_buffer_ready_ack,
    output          o_out_buffer_en,
    output          o_out_buffer_last,
    output [31:0]   o_out_buffer_data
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
                state for multiple camera transfer
**************************************************************************/
typedef enum {
    Pra_Multiple_Transfer_Idle,

    Pra_Multiple_Transfer_0_Ready,
    Pra_Multiple_Transfer_0_Doing,
    Pra_Multiple_Transfer_0_Done,

    Pra_Multiple_Transfer_1_Ready,
    Pra_Multiple_Transfer_1_Doing,
    Pra_Multiple_Transfer_1_Done,

    Pra_Multiple_Transfer_2_Ready,
    Pra_Multiple_Transfer_2_Doing,
    Pra_Multiple_Transfer_2_Done,

    Pra_Multiple_Transfer_3_Ready,
    Pra_Multiple_Transfer_3_Doing,
    Pra_Multiple_Transfer_3_Done,

    Pra_Multiple_Transfer_4_Ready,
    Pra_Multiple_Transfer_4_Doing,
    Pra_Multiple_Transfer_4_Done,

    Pra_Multiple_Transfer_5_Ready,
    Pra_Multiple_Transfer_5_Doing,
    Pra_Multiple_Transfer_5_Done,

    Pra_Multiple_Transfer_6_Ready,
    Pra_Multiple_Transfer_6_Doing,
    Pra_Multiple_Transfer_6_Done,

    Pra_Multiple_Transfer_7_Ready,
    Pra_Multiple_Transfer_7_Doing,
    Pra_Multiple_Transfer_7_Done,

    Pra_Multiple_Transfer_Wait,

    Pra_Multiple_Transfer_Done

} Pra_Multiple_Transfer;

Pra_Multiple_Transfer State_Multiple_Transfer=Pra_Multiple_Transfer_Idle;
Pra_Multiple_Transfer State_Multiple_Transfer_Delay=Pra_Multiple_Transfer_Idle;

always_ff @(posedge i_clk)
begin
    State_Multiple_Transfer_Delay<=State_Multiple_Transfer;
end

logic Buffer_Read_Done;

always_ff @(posedge i_clk)
begin
    case(State_Multiple_Transfer)
    Pra_Multiple_Transfer_Idle:
    begin
      if(i_in_buffer_0_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_0_Ready;
      end
      else if(i_in_buffer_1_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_1_Ready;
      end
      else if(i_in_buffer_2_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_2_Ready;
      end
      else if(i_in_buffer_3_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_3_Ready;
      end

      else if(i_in_buffer_4_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_4_Ready;
      end
      else if(i_in_buffer_5_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_5_Ready;
      end
      else if(i_in_buffer_6_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_6_Ready;
      end
      else if(i_in_buffer_7_ready&i_out_buffer_ready)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_7_Ready;
      end

      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_Idle;
      end
    end



    //----0
    Pra_Multiple_Transfer_0_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_0_Doing;
    end
    Pra_Multiple_Transfer_0_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_0_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_0_Doing;
      end
    end
    Pra_Multiple_Transfer_0_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----1
    Pra_Multiple_Transfer_1_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_1_Doing;
    end
    Pra_Multiple_Transfer_1_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_1_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_1_Doing;
      end
    end
    Pra_Multiple_Transfer_1_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----2
    Pra_Multiple_Transfer_2_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_2_Doing;
    end
    Pra_Multiple_Transfer_2_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_2_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_2_Doing;
      end
    end
    Pra_Multiple_Transfer_2_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----3
    Pra_Multiple_Transfer_3_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_3_Doing;
    end
    Pra_Multiple_Transfer_3_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_3_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_3_Doing;
      end
    end
    Pra_Multiple_Transfer_3_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end

    //----4
    Pra_Multiple_Transfer_4_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_4_Doing;
    end
    Pra_Multiple_Transfer_4_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_4_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_4_Doing;
      end
    end
    Pra_Multiple_Transfer_4_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----5
    Pra_Multiple_Transfer_5_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_5_Doing;
    end
    Pra_Multiple_Transfer_5_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_5_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_5_Doing;
      end
    end
    Pra_Multiple_Transfer_5_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----6
    Pra_Multiple_Transfer_6_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_6_Doing;
    end
    Pra_Multiple_Transfer_6_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_6_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_6_Doing;
      end
    end
    Pra_Multiple_Transfer_6_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end
    //----7
    Pra_Multiple_Transfer_7_Ready:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_7_Doing;
    end
    Pra_Multiple_Transfer_7_Doing:
    begin
      if(Buffer_Read_Done)
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_7_Done;
      end
      else
      begin
        State_Multiple_Transfer<=Pra_Multiple_Transfer_7_Doing;
      end
    end
    Pra_Multiple_Transfer_7_Done:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Wait;
    end


    Pra_Multiple_Transfer_Wait:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Done;
    end

    Pra_Multiple_Transfer_Done://debug fixed 2022-07-28
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Idle;
    end


    default:
    begin
      State_Multiple_Transfer<=Pra_Multiple_Transfer_Idle;
    end
    endcase
end



/*************************************************************************
                    Check the state and "Buffer_Read_Ready" value
**************************************************************************/
logic Buffer_Read_Ready=0;
assign o_out_buffer_ready_ack=Buffer_Read_Ready;

always_ff @(posedge i_clk)
begin
    if(
            State_Multiple_Transfer==Pra_Multiple_Transfer_0_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_1_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_2_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_3_Ready ||
            State_Multiple_Transfer==Pra_Multiple_Transfer_4_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_5_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_6_Ready || 
            State_Multiple_Transfer==Pra_Multiple_Transfer_7_Ready)
    begin
        Buffer_Read_Ready<=1;
    end
    else
    begin
        Buffer_Read_Ready<=0;
    end
end

logic Buffer_Read_En_Temp;
logic Buffer_Read_Last_Temp;

Common_Ready_By_Signal  Common_Ready_By_Signal (
    .i_clk                   ( i_clk          ),
    .i_ready                 ( Buffer_Read_Ready        ),
    .i_en_length             ( Pra_Block_Package_Size_32Bit    ),

    .o_en_done               ( Buffer_Read_Done      ),
    .o_en_counter            (    ),
    .o_en                    ( Buffer_Read_En_Temp           ),
    .o_last                  ( Buffer_Read_Last_Temp           )
);


/*************************************************************************
                    Check the state and assign ack value
**************************************************************************/
logic In_Buffer_0_Ready_Ack=0;
logic In_Buffer_1_Ready_Ack=0;
logic In_Buffer_2_Ready_Ack=0;
logic In_Buffer_3_Ready_Ack=0;
logic In_Buffer_4_Ready_Ack=0;
logic In_Buffer_5_Ready_Ack=0;
logic In_Buffer_6_Ready_Ack=0;
logic In_Buffer_7_Ready_Ack=0;

always_ff @(posedge i_clk)
begin
    case(State_Multiple_Transfer)
    Pra_Multiple_Transfer_0_Done:
    begin
        In_Buffer_0_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_1_Done:
    begin
        In_Buffer_1_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_2_Done:
    begin
        In_Buffer_2_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_3_Done:
    begin
        In_Buffer_3_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_4_Done:
    begin
        In_Buffer_4_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_5_Done:
    begin
        In_Buffer_5_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_6_Done:
    begin
        In_Buffer_6_Ready_Ack<=1;
    end
    Pra_Multiple_Transfer_7_Done:
    begin
        In_Buffer_7_Ready_Ack<=1;
    end
    default:
    begin
        In_Buffer_0_Ready_Ack<=0;
        In_Buffer_1_Ready_Ack<=0;
        In_Buffer_2_Ready_Ack<=0;
        In_Buffer_3_Ready_Ack<=0;
        In_Buffer_4_Ready_Ack<=0;
        In_Buffer_5_Ready_Ack<=0;
        In_Buffer_6_Ready_Ack<=0;
        In_Buffer_7_Ready_Ack<=0;
    end
    endcase
end

assign o_in_buffer_0_ready_done_ack=In_Buffer_0_Ready_Ack;
assign o_in_buffer_1_ready_done_ack=In_Buffer_1_Ready_Ack;
assign o_in_buffer_2_ready_done_ack=In_Buffer_2_Ready_Ack;
assign o_in_buffer_3_ready_done_ack=In_Buffer_3_Ready_Ack;
assign o_in_buffer_4_ready_done_ack=In_Buffer_4_Ready_Ack;
assign o_in_buffer_5_ready_done_ack=In_Buffer_5_Ready_Ack;
assign o_in_buffer_6_ready_done_ack=In_Buffer_6_Ready_Ack;
assign o_in_buffer_7_ready_done_ack=In_Buffer_7_Ready_Ack;


/*************************************************************************
                    Check the state and assign en value
**************************************************************************/

logic In_Buffer_0_Read_En=0;
logic In_Buffer_1_Read_En=0;
logic In_Buffer_2_Read_En=0;
logic In_Buffer_3_Read_En=0;
logic In_Buffer_4_Read_En=0;
logic In_Buffer_5_Read_En=0;
logic In_Buffer_6_Read_En=0;
logic In_Buffer_7_Read_En=0;

assign o_in_buffer_0_read_en=In_Buffer_0_Read_En;
assign o_in_buffer_1_read_en=In_Buffer_1_Read_En;
assign o_in_buffer_2_read_en=In_Buffer_2_Read_En;
assign o_in_buffer_3_read_en=In_Buffer_3_Read_En;
assign o_in_buffer_4_read_en=In_Buffer_4_Read_En;
assign o_in_buffer_5_read_en=In_Buffer_5_Read_En;
assign o_in_buffer_6_read_en=In_Buffer_6_Read_En;
assign o_in_buffer_7_read_en=In_Buffer_7_Read_En;

always_ff @(posedge i_clk)
begin
    case(State_Multiple_Transfer)
    Pra_Multiple_Transfer_0_Doing:
    begin
        In_Buffer_0_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_1_Doing:
    begin
        In_Buffer_1_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_2_Doing:
    begin
        In_Buffer_2_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_3_Doing:
    begin
        In_Buffer_3_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_4_Doing:
    begin
        In_Buffer_4_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_5_Doing:
    begin
        In_Buffer_5_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_6_Doing:
    begin
        In_Buffer_6_Read_En<=Buffer_Read_En_Temp;
    end
    Pra_Multiple_Transfer_7_Doing:
    begin
        In_Buffer_7_Read_En<=Buffer_Read_En_Temp;
    end
    default:
    begin
        In_Buffer_0_Read_En<=0;
        In_Buffer_1_Read_En<=0;
        In_Buffer_2_Read_En<=0;
        In_Buffer_3_Read_En<=0;
        In_Buffer_4_Read_En<=0;
        In_Buffer_5_Read_En<=0;
        In_Buffer_6_Read_En<=0;
        In_Buffer_7_Read_En<=0;
    end
    endcase
end

/*************************************************************************
                    Check the state and assign Out_Buffer_Data
**************************************************************************/

logic [31:0] Out_Buffer_Data=0;

always_ff @(posedge i_clk)
begin
    case(State_Multiple_Transfer_Delay)
    Pra_Multiple_Transfer_0_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_0_read_data;
    end
    Pra_Multiple_Transfer_1_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_1_read_data;
    end
    Pra_Multiple_Transfer_2_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_2_read_data;
    end
    Pra_Multiple_Transfer_3_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_3_read_data;
    end
    Pra_Multiple_Transfer_4_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_4_read_data;
    end
    Pra_Multiple_Transfer_5_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_5_read_data;
    end
    Pra_Multiple_Transfer_6_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_6_read_data;
    end
    Pra_Multiple_Transfer_7_Doing:
    begin
        Out_Buffer_Data<=i_in_buffer_7_read_data;
    end
    default:
    begin
        Out_Buffer_Data<=0;
    end
    endcase
end


/*************************************************************************
               output
**************************************************************************/

assign o_out_buffer_data=Out_Buffer_Data;


logic [2:0] Out_Buffer_En=0;
always_ff @(posedge i_clk)
begin
    Out_Buffer_En[0]<=Buffer_Read_En_Temp;
    Out_Buffer_En[1]<=Out_Buffer_En[0];
    Out_Buffer_En[2]<=Out_Buffer_En[1];
end
assign o_out_buffer_en=Out_Buffer_En[2];


logic [2:0] Out_Buffer_Last=0;
always_ff @(posedge i_clk)
begin
    Out_Buffer_Last[0]<=Buffer_Read_Last_Temp;
    Out_Buffer_Last[1]<=Out_Buffer_Last[0];
    Out_Buffer_Last[2]<=Out_Buffer_Last[1];
end
assign o_out_buffer_last=Out_Buffer_Last[2];









endmodule
