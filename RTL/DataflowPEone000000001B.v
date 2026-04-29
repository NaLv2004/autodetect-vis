 module DataflowPEone000000001B (
  InD_inv_0_0,
  Inv6_0_0,
 Outv7_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inv6_0_0;
  // Output Signals
 output [8:0] Outv7_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] v6_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000012A_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000001  u_000000012B_Delay0000000001(.i_data(Inv6_0_0), .o_data(v6_0_0));
PEinterone000000001B  u_0000000001_PEinterone000000001B(.o_data_v7(Outv7_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_v6(v6_0_0), .i_rst_n(i_rst_n));
 endmodule
