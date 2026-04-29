 module DataflowPEone0000000005 (
  Inx1_0_0,
  Inx0_0_0,
 Outm1_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx1_0_0;
 input [8:0] Inx0_0_0;
  // Output Signals
 output [8:0] Outm1_0_0;
 wire [8:0] x1_0_0;
 wire [8:0] x0_0_0;
 // Assign Input to edge PEs
Delay0000000011  u_0000000002_Delay0000000011(.i_data(Inx1_0_0), .o_data(x1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000089_Delay0000000001(.i_data(Inx0_0_0), .o_data(x0_0_0));
PEinterone0000000005  u_0000000001_PEinterone0000000005(.o_data_m1(Outm1_0_0), .i_clk(i_clk), .i_data_x1(x1_0_0), .i_data_x0(x0_0_0), .i_rst_n(i_rst_n));
 endmodule
