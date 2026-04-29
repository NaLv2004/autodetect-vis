 module DataflowPEone0000000065 (
  InD_inv_0_0,
  Ind25_0_0,
 Outv19_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind25_0_0;
  // Output Signals
 output [8:0] Outv19_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d25_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000233_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000031  u_0000000003_Delay0000000031(.i_data(Ind25_0_0), .o_data(d25_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000065  u_0000000001_PEinterone0000000065(.o_data_v19(Outv19_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d25(d25_0_0), .i_rst_n(i_rst_n));
 endmodule
