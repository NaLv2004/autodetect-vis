 module DataflowPEone000000001A (
  InD_inv_0_0,
  Inm2_0_0,
 Outv6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inm2_0_0;
  // Output Signals
 output [8:0] Outv6_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] m2_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000129_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000013  u_0000000002_Delay0000000013(.i_data(Inm2_0_0), .o_data(m2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000001A  u_0000000001_PEinterone000000001A(.o_data_v6(Outv6_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_m2(m2_0_0), .i_rst_n(i_rst_n));
 endmodule
