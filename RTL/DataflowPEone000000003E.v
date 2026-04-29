 module DataflowPEone000000003E (
  InD_inv_0_0,
  Inv11_0_0,
 Outv13_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inv11_0_0;
  // Output Signals
 output [8:0] Outv13_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] v11_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001F8_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000036  u_0000000003_Delay0000000036(.i_data(Inv11_0_0), .o_data(v11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000003E  u_0000000001_PEinterone000000003E(.o_data_v13(Outv13_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_v11(v11_0_0), .i_rst_n(i_rst_n));
 endmodule
