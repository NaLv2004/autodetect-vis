 module DataflowPEone000000003A (
  Insigma2_0_0,
  Inv11_0_0,
 Outv_sig23_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Inv11_0_0;
  // Output Signals
 output [8:0] Outv_sig23_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] v11_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001F4_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay0000000044  u_0000000001_Delay0000000044(.i_data(Inv11_0_0), .o_data(v11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000003A  u_0000000001_PEinterone000000003A(.o_data_v_sig23(Outv_sig23_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_v11(v11_0_0), .i_rst_n(i_rst_n));
 endmodule
