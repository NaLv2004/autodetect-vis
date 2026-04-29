 module DataflowPEone0000000054 (
  InD_inv_0_0,
  Inv15_0_0,
 Outv17_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inv15_0_0;
  // Output Signals
 output [8:0] Outv17_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] v15_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000218_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000031  u_0000000002_Delay0000000031(.i_data(Inv15_0_0), .o_data(v15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000054  u_0000000001_PEinterone0000000054(.o_data_v17(Outv17_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_v15(v15_0_0), .i_rst_n(i_rst_n));
 endmodule
