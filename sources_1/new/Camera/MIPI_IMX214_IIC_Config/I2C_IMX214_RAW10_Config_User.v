`timescale 1ns/1ns

module    I2C_IMX214_RAW10_Config_User
(
    input        [15:0]   REG_ANA_Gain_Global,

    input        [15:0]   REG_DIG_Gain_GR,
    input        [15:0]   REG_DIG_Gain_R,
    input        [15:0]   REG_DIG_Gain_B,
    input        [15:0]   REG_DIG_Gain_GB,
    input        [15:0]   REG_Fine_Integration_Time,
    input        [15:0]   REG_Coarse_Integration_Time,

    input        [9:0]    LUT_INDEX,
    output  reg  [23:0]   LUT_DATA,
    output       [9:0]    LUT_SIZE
);

assign    LUT_SIZE = 10'd15;

//-----------------------------------------------------------------
/////////////////////    Config Data LUT      //////////////////////////    
always@(*)
begin
    case(LUT_INDEX)
     00:        LUT_DATA=24'h022000; // HDR mode - Normal

     01:        LUT_DATA={16'h0204,REG_ANA_Gain_Global[15:8]};// Analogue GAIN SETTINGS
     02:        LUT_DATA={16'h0205,REG_ANA_Gain_Global[7:0]};

     03:        LUT_DATA={16'h020E,REG_DIG_Gain_GR[15:8]};// Digital Gain Gr
     04:        LUT_DATA={16'h020F,REG_DIG_Gain_GR[7:0]};
     05:        LUT_DATA={16'h0210,REG_DIG_Gain_R[15:8]};// Digital Gain R
     06:        LUT_DATA={16'h0211,REG_DIG_Gain_R[7:0]};
     07:        LUT_DATA={16'h0212,REG_DIG_Gain_B[15:8]};// Digital Gain B
     08:        LUT_DATA={16'h0213,REG_DIG_Gain_B[7:0]};
     09:        LUT_DATA={16'h0214,REG_DIG_Gain_GB[15:8]};// Digital Gain Gb
     10:        LUT_DATA={16'h0215,REG_DIG_Gain_GB[7:0]};

     11:        LUT_DATA={16'h0200,REG_Fine_Integration_Time[15:8]};// Digital Gain Gb
     12:        LUT_DATA={16'h0201,REG_Fine_Integration_Time[7:0]};
     13:        LUT_DATA={16'h0202,REG_Coarse_Integration_Time[15:8]};// Digital Gain Gb
     14:        LUT_DATA={16'h0203,REG_Coarse_Integration_Time[7:0]};

     default:   LUT_DATA=24'h000000;
    endcase
end



	//  68:        LUT_DATA<=24'h020403;// Analogue GAIN SETTINGS
	//  69:        LUT_DATA<=24'h020580;

	//  70:        LUT_DATA<=24'h020E02;// Digital Gain Gr
	//  71:        LUT_DATA<=24'h020F40;
	//  72:        LUT_DATA<=24'h021004;// Digital Gain R
	//  73:        LUT_DATA<=24'h021100;
	//  74:        LUT_DATA<=24'h021203;// Digital Gain B
	//  75:        LUT_DATA<=24'h021300;
	//  76:        LUT_DATA<=24'h021402;// Digital Gain Gb
	//  77:        LUT_DATA<=24'h021540;

endmodule
