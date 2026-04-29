 module DataflowPEone000000001E (
  InC21_0_0,
  Inv7_0_0,
  InC22_0_0,
  Ind8_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC21_0_0;
 input [8:0] Inv7_0_0;
 input [8:0] InC22_0_0;
 input [8:0] Ind8_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C21_0_0;
 wire [8:0] v7_0_0;
 wire [8:0] C22_0_0;
 wire [8:0] d8_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000152_Delay0000000001(.i_data(InC21_0_0), .o_data(C21_0_0));
Delay000000002A  u_0000000001_Delay000000002A(.i_data(Inv7_0_0), .o_data(v7_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000153_Delay0000000001(.i_data(InC22_0_0), .o_data(C22_0_0));
Delay000000002B  u_0000000001_Delay000000002B(.i_data(Ind8_0_0), .o_data(d8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000001E  u_0000000001_PEinterone000000001E(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C21(C21_0_0), .i_data_v7(v7_0_0), .i_data_C22(C22_0_0), .i_data_d8(d8_0_0), .i_rst_n(i_rst_n));
 endmodule
