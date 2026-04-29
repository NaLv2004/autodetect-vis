 module DataflowPEone000000004A (
  Insigma2_0_0,
  Ind18_0_0,
 Outv_sig26_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind18_0_0;
  // Output Signals
 output [8:0] Outv_sig26_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d18_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000020E_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000B  u_0000000007_Delay000000000B(.i_data(Ind18_0_0), .o_data(d18_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000004A  u_0000000001_PEinterone000000004A(.o_data_v_sig26(Outv_sig26_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d18(d18_0_0), .i_rst_n(i_rst_n));
 endmodule
