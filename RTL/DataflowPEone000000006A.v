 module DataflowPEone000000006A (
  InD_inv_0_0,
  Inv20_0_0,
 Outv21_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inv20_0_0;
  // Output Signals
 output [8:0] Outv21_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] v20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000239_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000030  u_0000000005_Delay0000000030(.i_data(Inv20_0_0), .o_data(v20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000006A  u_0000000001_PEinterone000000006A(.o_data_v21(Outv21_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_v20(v20_0_0), .i_rst_n(i_rst_n));
 endmodule
