 module DataflowPEone0000000030 (
  InC29_0_0,
  Ind10_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC29_0_0;
 input [8:0] Ind10_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C29_0_0;
 wire [8:0] d10_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001A5_Delay0000000001(.i_data(InC29_0_0), .o_data(C29_0_0));
Delay000000002D  u_0000000002_Delay000000002D(.i_data(Ind10_0_0), .o_data(d10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000030  u_0000000001_PEinterone0000000030(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C29(C29_0_0), .i_data_d10(d10_0_0), .i_rst_n(i_rst_n));
 endmodule
