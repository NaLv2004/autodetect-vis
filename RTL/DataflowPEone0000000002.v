 module DataflowPEone0000000002 (
  InD_inv_0_0,
  Ind1_0_0,
 Outv1_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind1_0_0;
  // Output Signals
 output [8:0] Outv1_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000083_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay000000000B  u_0000000001_Delay000000000B(.i_data(Ind1_0_0), .o_data(d1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000002  u_0000000001_PEinterone0000000002(.o_data_v1(Outv1_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d1(d1_0_0), .i_rst_n(i_rst_n));
 endmodule
