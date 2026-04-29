 module DataflowPEone000000005C (
  InC60_0_0,
  Inv17_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC60_0_0;
 input [8:0] Inv17_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C60_0_0;
 wire [8:0] v17_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000229_Delay0000000001(.i_data(InC60_0_0), .o_data(C60_0_0));
Delay000000002C  u_0000000002_Delay000000002C(.i_data(Inv17_0_0), .o_data(v17_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000005C  u_0000000001_PEinterone000000005C(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C60(C60_0_0), .i_data_v17(v17_0_0), .i_rst_n(i_rst_n));
 endmodule
