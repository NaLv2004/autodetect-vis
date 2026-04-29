 module DataflowPEone0000000031 (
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
Delay000000002A  u_0000000003_Delay000000002A(.i_data(Inx3_0_0), .o_data(x3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000040  u_0000000001_Delay0000000040(.i_data(Inx2_0_0), .o_data(x2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000031  u_0000000001_PEinterone0000000031(.o_data_m3(Outm3_0_0), .i_clk(i_clk), .i_data_x3(x3_0_0), .i_data_x2(x2_0_0), .i_rst_n(i_rst_n));
 endmodule
