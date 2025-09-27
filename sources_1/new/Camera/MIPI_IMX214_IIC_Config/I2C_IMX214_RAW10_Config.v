`timescale 1ns/1ns
module	I2C_IMX214_RAW10_Config
(
	input		[9:0]	LUT_INDEX,
	output	reg	[23:0]	LUT_DATA,
	output		[9:0]	LUT_SIZE
);

assign	LUT_SIZE = 10'd88;

//-----------------------------------------------------------------
/////////////////////	Config Data LUT	  //////////////////////////	
always@(*)
begin
	case(LUT_INDEX)
 	 0:         LUT_DATA<=24'h013619;//external clock settings 25 MHz
	 1:         LUT_DATA<=24'h013700;
	 2:         LUT_DATA<=24'h010100;// Image Orientation  normal/normal
	 3:         LUT_DATA<=24'h010501;// Mask Corrupted Frames - On
	 4:         LUT_DATA<=24'h010601;// Fast Standby - On
	 5:         LUT_DATA<=24'h455002;//?????
	 6:         LUT_DATA<=24'h011403; // CSI Lane Mode -- 4 lanes
	 7:         LUT_DATA<=24'h022000; // HDR mode - Normal
	 8:         LUT_DATA<=24'h022111; // Resolution Reduction] 
	 9:         LUT_DATA<=24'h022201; // Exposure Ratio
	 10:        LUT_DATA<=24'h034004;// Total number of lines per frame (16-bit) - divisable by 2
	 11:        LUT_DATA<=24'h03415C;// h45C = 1116
	 12:        LUT_DATA<=24'h034213;// Total number of pixels per line (16-bit) - divisable by 8
	 13:        LUT_DATA<=24'h034388;// h1388 = 5000
	 14:        LUT_DATA<=24'h034400;// X address start
	 15:        LUT_DATA<=24'h0345B8;//
	 16:        LUT_DATA<=24'h034601;// Y addrss start
	 17:        LUT_DATA<=24'h0347E0;//
	 18:        LUT_DATA<=24'h03480F;// X address end
	 19:        LUT_DATA<=24'h0349B7;//
	 20:        LUT_DATA<=24'h034A0A;// Y address end
	 21:        LUT_DATA<=24'h034B4F;//
	 22:        LUT_DATA<=24'h038101;// X Increment for even pixels
	 23:        LUT_DATA<=24'h038301;// X Increment for odd pixels
	 24:        LUT_DATA<=24'h038501;// Y Incremetn for even pixels
	 25:        LUT_DATA<=24'h038701;// Y Increment for odd pixels
	 26:        LUT_DATA<=24'h090001;// Binning Mode - Enable
	 27:        LUT_DATA<=24'h090122;// Binning Type - 22 - V:1/2, H:1/2
	 28:        LUT_DATA<=24'h090202;// Binning Weight - Bayer weighting 02
	 29:        LUT_DATA<=24'h01120A;// OUTPUT SIZE SETTINGS - RAW10
	 30:        LUT_DATA<=24'h01130A;
//1920*1080	 
//	 31:        LUT_DATA<=24'h034C07;// Output X Crop Size   h0780 = 1920
//	 32:        LUT_DATA<=24'h034D80;// 
//	 33:        LUT_DATA<=24'h034E04;// Output Y Crop Size   h0438 = 1080
//	 34:        LUT_DATA<=24'h034F38;//

//1080*720
	 31:        LUT_DATA<=24'h034C04;// Output X Crop Size   h0780 = 1920
	 32:        LUT_DATA<=24'h034D38;// 
	 33:        LUT_DATA<=24'h034E02;// Output Y Crop Size   h0438 = 1080
	 34:        LUT_DATA<=24'h034FD0;//
	 
	 35:        LUT_DATA<=24'h040100;// Scaling Mode - No scaling
	 36:        LUT_DATA<=24'h040400;// Down Scale Factor - 9-bit
	 37:        LUT_DATA<=24'h040510;// 
//1920*1080 offset 0
//	 38:        LUT_DATA<=24'h040800;// Digital Crop X offset   
//	 39:        LUT_DATA<=24'h040900;//
//	 40:        LUT_DATA<=24'h040A00;// Digital Crop Y offset
//	 41:        LUT_DATA<=24'h040B00;//
//	 42:        LUT_DATA<=24'h040C07;// Digital Crop image width
//	 43:        LUT_DATA<=24'h040D80;//
//	 44:        LUT_DATA<=24'h040E04;// Digital Crop image height
//	 45:        LUT_DATA<=24'h040F38;//
//1080*720 offset 
	 38:        LUT_DATA<=24'h040801;// Digital Crop X offset=420   
	 39:        LUT_DATA<=24'h0409A4;//
	 40:        LUT_DATA<=24'h040A00;// Digital Crop Y offset=180
	 41:        LUT_DATA<=24'h040BB4;//
	 42:        LUT_DATA<=24'h040C04;// Digital Crop image width
	 43:        LUT_DATA<=24'h040D38;//
	 44:        LUT_DATA<=24'h040E02;// Digital Crop image height
	 45:        LUT_DATA<=24'h040FD0;//

	 46:        LUT_DATA<=24'h030105;// Video Timing Pixel Clock Divider, 5 to 10 (dec) : 1/4 to 1/10
	 47:        LUT_DATA<=24'h030302;// Video Timing System Clock Divider ,2 (dec) : 1/2,4 (dec) : 1/4
//	 48:        LUT_DATA<=24'h030504;// Pre PLL clock divider,1 to 15 (dec) : 1/1 to 1/15,INCK / PREPLLCK_VT_DIV
	 48:        LUT_DATA<=24'h030508;// Pre PLL clock divider,1 to 15 (dec) : 1/1 to 1/15,INCK / PREPLLCK_VT_DIV
	 49:        LUT_DATA<=24'h030600;// PLL multiplier Value - 16-bit
	 50:        LUT_DATA<=24'h03077C;//7c
	 51:        LUT_DATA<=24'h03090A;// Output Pixel Clock Divider
	 52:        LUT_DATA<=24'h030B01;// Output Sys Clock Divider
	 53:        LUT_DATA<=24'h031001;// PLL mode - dual
	 54:        LUT_DATA<=24'h030D08;// Pre PLL Clk Op divider
	 55:        LUT_DATA<=24'h030E00;// PLL OP multiplier
	 56:        LUT_DATA<=24'h030F6E;//110,371.25M
	 57:        LUT_DATA<=24'h08200B;// Target Frequency 32-bit
	 58:        LUT_DATA<=24'h08219A;
	 59:        LUT_DATA<=24'h082200;
	 60:        LUT_DATA<=24'h082300;
	 61:        LUT_DATA<=24'h0B0601;// Dynamic defect compensation -ENABLE 
	 62:        LUT_DATA<=24'h30A203;// Chroma (and Luminance) Noise Reduction --off
	 63:        LUT_DATA<=24'h301300;// STATS Data output - OFF
	 64:        LUT_DATA<=24'h020204;// Coarse INTEGRATION TIME  16-bit
	 65:        LUT_DATA<=24'h020352;//
	 66:        LUT_DATA<=24'h022401;// Direct short INTEGRATION TIME  16-bit
	 67:        LUT_DATA<=24'h0225F4;//
	 68:        LUT_DATA<=24'h020403;// Analogue GAIN SETTINGS
	 69:        LUT_DATA<=24'h020580;
	 70:        LUT_DATA<=24'h020E02;// Digital Gain Gr
	 71:        LUT_DATA<=24'h020F40;
	 72:        LUT_DATA<=24'h021004;// Digital Gain R
	 73:        LUT_DATA<=24'h021100;
	 74:        LUT_DATA<=24'h021203;// Digital Gain B
	 75:        LUT_DATA<=24'h021300;
	 76:        LUT_DATA<=24'h021402;// Digital Gain Gb
	 77:        LUT_DATA<=24'h021540;
	 78:        LUT_DATA<=24'h021600;// Short Analogue Gain
	 79:        LUT_DATA<=24'h021700;
	 80:        LUT_DATA<=24'h504000;// Clock Mode during Frame Blanking - stay in HS
	 81:        LUT_DATA<=24'h504100;
	 82:        LUT_DATA<=24'h035000;// Frame length control - auto frame length 
	 83:        LUT_DATA<=24'h080801;// DPHY control : Use UI control
	 84:        LUT_DATA<=24'h060100;//Pattern generator mode setting,0x0000: Disables the pattern generator.0x0001: Solid Color,0x0002: 100 % Color Bar,0x0003: Fade to grey Color Bar
	 85:        LUT_DATA<=24'h060201;
	 86:        LUT_DATA<=24'h060300;//R data value for Solid Color mode
	 87:        LUT_DATA<=24'h010001;// Start Streaming
	 default:   LUT_DATA<=24'h000000;
	endcase
end

endmodule
