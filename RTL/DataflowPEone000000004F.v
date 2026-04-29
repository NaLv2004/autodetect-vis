 module DataflowPEone000000004F (
  InD_inv_0_0,
  Inm4_0_0,
 Outv15_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inm4_0_0;
  // Output Signals
 output [8:0] Outv15_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] m4_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000213_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000043  u_0000000002_Delay0000000043(.i_data(Inm4_0_0), .o_data(m4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000004F  u_0000000001_PEinterone000000004F(.o_data_v15(Outv15_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_m4(m4_0_0), .i_rst_n(i_rst_n));
 endmodule
