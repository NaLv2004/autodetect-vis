 module DataflowPEone000000003C (
  InD_inv_0_0,
  Ind15_0_0,
 Outv12_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind15_0_0;
  // Output Signals
 output [8:0] Outv12_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d15_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001F6_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000036  u_0000000002_Delay0000000036(.i_data(Ind15_0_0), .o_data(d15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000003C  u_0000000001_PEinterone000000003C(.o_data_v12(Outv12_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d15(d15_0_0), .i_rst_n(i_rst_n));
 endmodule
