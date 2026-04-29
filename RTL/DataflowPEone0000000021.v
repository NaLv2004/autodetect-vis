 module DataflowPEone0000000021 (
  InD_inv_0_0,
  Ind9_0_0,
 Outv8_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind9_0_0;
  // Output Signals
 output [8:0] Outv8_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d9_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000176_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000001  u_0000000177_Delay0000000001(.i_data(Ind9_0_0), .o_data(d9_0_0));
PEinterone0000000021  u_0000000001_PEinterone0000000021(.o_data_v8(Outv8_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d9(d9_0_0), .i_rst_n(i_rst_n));
 endmodule
