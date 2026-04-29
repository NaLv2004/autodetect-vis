 module DataflowPEone000000003F (
  Inx3_0_0,
  InC33_0_0,
  Ind13_0_0,
  InC34_0_0,
  InC35_0_0,
  Ind14_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx3_0_0;
 input [8:0] InC33_0_0;
 input [8:0] Ind13_0_0;
 input [8:0] InC34_0_0;
 input [8:0] InC35_0_0;
 input [8:0] Ind14_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] x3_0_0;
 wire [8:0] C33_0_0;
 wire [8:0] d13_0_0;
 wire [8:0] C34_0_0;
 wire [8:0] C35_0_0;
 wire [8:0] d14_0_0;
 // Assign Input to edge PEs
Delay0000000037  u_0000000002_Delay0000000037(.i_data(Inx3_0_0), .o_data(x3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001F9_Delay0000000001(.i_data(InC33_0_0), .o_data(C33_0_0));
Delay000000001C  u_0000000003_Delay000000001C(.i_data(Ind13_0_0), .o_data(d13_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001FA_Delay0000000001(.i_data(InC34_0_0), .o_data(C34_0_0));
Delay0000000001  u_00000001FB_Delay0000000001(.i_data(InC35_0_0), .o_data(C35_0_0));
Delay000000001A  u_0000000003_Delay000000001A(.i_data(Ind14_0_0), .o_data(d14_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000003F  u_0000000001_PEinterone000000003F(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_x3(x3_0_0), .i_data_C33(C33_0_0), .i_data_d13(d13_0_0), .i_data_C34(C34_0_0), .i_data_C35(C35_0_0), .i_data_d14(d14_0_0), .i_rst_n(i_rst_n));
 endmodule
