 module DataflowPEone0000000018 (
  Iny_0_0,
  Inb6_0_0,
 Outr2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Iny_0_0;
 input [8:0] Inb6_0_0;
  // Output Signals
 output [8:0] Outr2_0_0;
 wire [8:0] y_0_0;
 wire [8:0] b6_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000125_Delay0000000001(.i_data(Iny_0_0), .o_data(y_0_0));
Delay0000000001  u_0000000126_Delay0000000001(.i_data(Inb6_0_0), .o_data(b6_0_0));
PEinterone0000000018  u_0000000001_PEinterone0000000018(.o_data_r2(Outr2_0_0), .i_clk(i_clk), .i_data_y(y_0_0), .i_data_b6(b6_0_0), .i_rst_n(i_rst_n));
 endmodule
