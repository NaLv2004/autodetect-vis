 module DataflowPEone0000000060 (
  Insigma2_0_0,
  Ind23_0_0,
 Outv_sig34_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Ind23_0_0;
  // Output Signals
 output [8:0] Outv_sig34_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] d23_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000022E_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay000000000B  u_0000000009_Delay000000000B(.i_data(Ind23_0_0), .o_data(d23_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000060  u_0000000001_PEinterone0000000060(.o_data_v_sig34(Outv_sig34_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_d23(d23_0_0), .i_rst_n(i_rst_n));
 endmodule
