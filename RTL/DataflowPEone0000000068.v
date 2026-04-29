 module DataflowPEone0000000068 (
  Insigma2_0_0,
  Inm5_0_0,
 Outv_sig40_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Inm5_0_0;
  // Output Signals
 output [8:0] Outv_sig40_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] m5_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000237_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay0000000034  u_0000000003_Delay0000000034(.i_data(Inm5_0_0), .o_data(m5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000068  u_0000000001_PEinterone0000000068(.o_data_v_sig40(Outv_sig40_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_m5(m5_0_0), .i_rst_n(i_rst_n));
 endmodule
