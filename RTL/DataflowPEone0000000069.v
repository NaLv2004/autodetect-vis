 module DataflowPEone0000000069 (
  Insigma2_0_0,
  Inv20_0_0,
 Outv_sig41_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Inv20_0_0;
  // Output Signals
 output [8:0] Outv_sig41_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] v20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000238_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000C  u_0000000005_Delay000000000C(.i_data(Inv20_0_0), .o_data(v20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000069  u_0000000001_PEinterone0000000069(.o_data_v_sig41(Outv_sig41_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_v20(v20_0_0), .i_rst_n(i_rst_n));
 endmodule
