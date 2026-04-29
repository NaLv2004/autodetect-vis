 module DataflowPEone0000000061 (
  Insigma2_0_0,
  Ind25_0_0,
 Outv_sig35_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind25_0_0;
  // Output Signals
 output [8:0] Outv_sig35_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d25_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000022F_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay0000000011  u_0000000006_Delay0000000011(.i_data(Ind25_0_0), .o_data(d25_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000061  u_0000000001_PEinterone0000000061(.o_data_v_sig35(Outv_sig35_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d25(d25_0_0), .i_rst_n(i_rst_n));
 endmodule
