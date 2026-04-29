 module DataflowPEone0000000072 (
  InC73_0_0,
  Inv20_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC73_0_0;
 input [8:0] Inv20_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C73_0_0;
 wire [8:0] v20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000024A_Delay0000000001(.i_data(InC73_0_0), .o_data(C73_0_0));
Delay0000000050  u_0000000001_Delay0000000050(.i_data(Inv20_0_0), .o_data(v20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000072  u_0000000001_PEinterone0000000072(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C73(C73_0_0), .i_data_v20(v20_0_0), .i_rst_n(i_rst_n));
 endmodule
