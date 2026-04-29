 module DataflowPEone0000000066 (
  InD_inv_0_0,
  Inm5_0_0,
 Outv20_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inm5_0_0;
  // Output Signals
 output [8:0] Outv20_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] m5_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000234_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000032  u_0000000002_Delay0000000032(.i_data(Inm5_0_0), .o_data(m5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000066  u_0000000001_PEinterone0000000066(.o_data_v20(Outv20_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_m5(m5_0_0), .i_rst_n(i_rst_n));
 endmodule
