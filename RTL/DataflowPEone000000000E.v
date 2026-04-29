 module DataflowPEone000000000E (
  InD_inv_0_0,
  Inm1_0_0,
 Outv4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inm1_0_0;
  // Output Signals
 output [8:0] Outv4_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] m1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000D4_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000017  u_0000000001_Delay0000000017(.i_data(Inm1_0_0), .o_data(m1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000000E  u_0000000001_PEinterone000000000E(.o_data_v4(Outv4_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_m1(m1_0_0), .i_rst_n(i_rst_n));
 endmodule
