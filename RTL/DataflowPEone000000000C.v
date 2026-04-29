 module DataflowPEone000000000C (
  Insigma2_0_0,
  Inm1_0_0,
 Outv_sig6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Inm1_0_0;
  // Output Signals
 output [8:0] Outv_sig6_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] m1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000D2_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay0000000016  u_0000000001_Delay0000000016(.i_data(Inm1_0_0), .o_data(m1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000000C  u_0000000001_PEinterone000000000C(.o_data_v_sig6(Outv_sig6_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_m1(m1_0_0), .i_rst_n(i_rst_n));
 endmodule
