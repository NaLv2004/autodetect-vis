 module DataflowPEone0000000047 (
  Inx4_0_0,
  Inx3_0_0,
 Outm4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx4_0_0;
 input [8:0] Inx3_0_0;
  // Output Signals
 output [8:0] Outm4_0_0;
 wire [8:0] x4_0_0;
 wire [8:0] x3_0_0;
 // Assign Input to edge PEs
Delay000000002A  u_0000000005_Delay000000002A(.i_data(Inx4_0_0), .o_data(x4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000040  u_0000000002_Delay0000000040(.i_data(Inx3_0_0), .o_data(x3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000047  u_0000000001_PEinterone0000000047(.o_data_m4(Outm4_0_0), .i_clk(i_clk), .i_data_x4(x4_0_0), .i_data_x3(x3_0_0), .i_rst_n(i_rst_n));
 endmodule
