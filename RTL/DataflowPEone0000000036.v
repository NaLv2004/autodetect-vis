 module DataflowPEone0000000036 (
  InD_inv_0_0,
  Inm3_0_0,
 Outv11_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InD_inv_0_0;
 input [8:0] Inm3_0_0;
  // Output Signals
 output [8:0] Outv11_0_0;
 wire [8:0] D_inv_0_0;
 wire [8:0] m3_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001B0_Delay0000000001(.i_data(InD_inv_0_0), .o_data(D_inv_0_0));
Delay000000002F  u_0000000002_Delay000000002F(.i_data(Inm3_0_0), .o_data(m3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000036  u_0000000001_PEinterone0000000036(.o_data_v11(Outv11_0_0), .i_clk(i_clk), .i_data_D_inv(D_inv_0_0), .i_data_m3(m3_0_0), .i_rst_n(i_rst_n));
 endmodule
