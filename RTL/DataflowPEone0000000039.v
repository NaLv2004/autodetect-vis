 module DataflowPEone0000000039 (
  Insigma2_0_0,
  Inm3_0_0,
 Outv_sig22_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Insigma2_0_0;
 input [8:0] Inm3_0_0;
  // Output Signals
 output [8:0] Outv_sig22_0_0;
 wire [8:0] sigma2_0_0;
 wire [8:0] m3_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001D3_Delay0000000001(.i_data(Insigma2_0_0), .o_data(sigma2_0_0));
Delay0000000043  u_0000000001_Delay0000000043(.i_data(Inm3_0_0), .o_data(m3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000039  u_0000000001_PEinterone0000000039(.o_data_v_sig22(Outv_sig22_0_0), .i_clk(i_clk), .i_data_sigma2(sigma2_0_0), .i_data_m3(m3_0_0), .i_rst_n(i_rst_n));
 endmodule
