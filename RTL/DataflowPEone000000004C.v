 module DataflowPEone000000004C (
  Insigma2_0_0,
  Ind20_0_0,
 Outv_sig28_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind20_0_0;
  // Output Signals
 output [8:0] Outv_sig28_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000210_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000B  u_0000000008_Delay000000000B(.i_data(Ind20_0_0), .o_data(d20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000004C  u_0000000001_PEinterone000000004C(.o_data_v_sig28(Outv_sig28_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d20(d20_0_0), .i_rst_n(i_rst_n));
 endmodule
