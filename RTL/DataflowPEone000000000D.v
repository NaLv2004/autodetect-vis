 module DataflowPEone000000000D (
  InD_inv_0_0,
  Ind4_0_0,
 Outv3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind4_0_0;
  // Output Signals
 output [8:0] Outv3_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d4_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000D3_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000010  u_0000000002_Delay0000000010(.i_data(Ind4_0_0), .o_data(d4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000000D  u_0000000001_PEinterone000000000D(.o_data_v3(Outv3_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d4(d4_0_0), .i_rst_n(i_rst_n));
 endmodule
