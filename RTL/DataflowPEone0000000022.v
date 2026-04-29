 module DataflowPEone0000000022 (
  Insigma2_0_0,
  Ind9_0_0,
 Outv_sig9_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind9_0_0;
  // Output Signals
 output [8:0] Outv_sig9_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d9_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000178_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000B  u_0000000004_Delay000000000B(.i_data(Ind9_0_0), .o_data(d9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000022  u_0000000001_PEinterone0000000022(.o_data_v_sig9(Outv_sig9_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d9(d9_0_0), .i_rst_n(i_rst_n));
 endmodule
