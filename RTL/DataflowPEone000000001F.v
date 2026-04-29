 module DataflowPEone000000001F (
  Inx3_0_0,
  Inx2_0_0,
 Outm3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx3_0_0;
 input [8:0] Inx2_0_0;
  // Output Signals
 output [8:0] Outm3_0_0;
 wire [8:0] x3_0_0;
 wire [8:0] x2_0_0;
 // Assign Input to edge PEs
Delay000000002B  u_0000000002_Delay000000002B(.i_data(Inx3_0_0), .o_data(x3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000002C  u_0000000001_Delay000000002C(.i_data(Inx2_0_0), .o_data(x2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000001F  u_0000000001_PEinterone000000001F(.o_data_m3(Outm3_0_0), .i_clk(i_clk), .i_data_x3(x3_0_0), .i_data_x2(x2_0_0), .i_rst_n(i_rst_n));
 endmodule
