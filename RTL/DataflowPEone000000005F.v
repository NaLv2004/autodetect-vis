 module DataflowPEone000000005F (
  InD_inv_0_0,
  Ind23_0_0,
 Outv18_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Ind23_0_0;
  // Output Signals
 output [8:0] Outv18_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] d23_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000022C_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay0000000001  u_000000022D_Delay0000000001(.i_data(Ind23_0_0), .o_data(d23_0_0));
PEinterone000000005F  u_0000000001_PEinterone000000005F(.o_data_v18(Outv18_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_d23(d23_0_0), .i_rst_n(i_rst_n));
 endmodule
