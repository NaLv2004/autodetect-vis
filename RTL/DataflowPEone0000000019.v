 module DataflowPEone0000000019 (
  InD_inv_0_0,
  Ind7_0_0,
 Outv5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind7_0_0;
  // Output Signals
 output [8:0] Outv5_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d7_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000127_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000001  u_0000000128_Delay0000000001(.i_data(Ind7_0_0), .o_data(d7_0_0));
PEinterone0000000019  u_0000000001_PEinterone0000000019(.o_data_v5(Outv5_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d7(d7_0_0), .i_rst_n(i_rst_n));
 endmodule
