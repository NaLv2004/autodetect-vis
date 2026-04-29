 module DataflowPEone0000000052 (
  InD_inv_0_0,
  Ind20_0_0,
 Outv16_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind20_0_0;
  // Output Signals
 output [8:0] Outv16_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000216_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000036  u_0000000004_Delay0000000036(.i_data(Ind20_0_0), .o_data(d20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000052  u_0000000001_PEinterone0000000052(.o_data_v16(Outv16_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d20(d20_0_0), .i_rst_n(i_rst_n));
 endmodule
