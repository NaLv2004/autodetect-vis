 module DataflowPEone0000000017 (
  Inx2_0_0,
  Inx1_0_0,
 Outm2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx2_0_0;
 input [8:0] Inx1_0_0;
  // Output Signals
 output [8:0] Outm2_0_0;
 wire [8:0] x2_0_0;
 wire [8:0] x1_0_0;
 // Assign Input to edge PEs
Delay0000000023  u_0000000002_Delay0000000023(.i_data(Inx2_0_0), .o_data(x2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000025  u_0000000001_Delay0000000025(.i_data(Inx1_0_0), .o_data(x1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000017  u_0000000001_PEinterone0000000017(.o_data_m2(Outm2_0_0), .i_clk(i_clk), .i_data_x2(x2_0_0), .i_data_x1(x1_0_0), .i_rst_n(i_rst_n));
 endmodule
