 module DataflowPEone0000000008 (
  Insigma2_0_0,
  Ind4_0_0,
 Outv_sig2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind4_0_0;
  // Output Signals
 output [8:0] Outv_sig2_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d4_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000CE_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000A  u_0000000002_Delay000000000A(.i_data(Ind4_0_0), .o_data(d4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000008  u_0000000001_PEinterone0000000008(.o_data_v_sig2(Outv_sig2_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d4(d4_0_0), .i_rst_n(i_rst_n));
 endmodule
