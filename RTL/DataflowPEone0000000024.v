 module DataflowPEone0000000024 (
  InD_inv_0_0,
  Inv9_0_0,
 Outv10_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inv9_0_0;
  // Output Signals
 output [8:0] Outv10_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] v9_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000017A_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000001  u_000000017B_Delay0000000001(.i_data(Inv9_0_0), .o_data(v9_0_0));
PEinterone0000000024  u_0000000001_PEinterone0000000024(.o_data_v10(Outv10_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_v9(v9_0_0), .i_rst_n(i_rst_n));
 endmodule
