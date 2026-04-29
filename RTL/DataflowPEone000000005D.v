 module DataflowPEone000000005D (
  Inx5_0_0,
  Inx4_0_0,
 Outm5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx5_0_0;
 input [8:0] Inx4_0_0;
  // Output Signals
 output [8:0] Outm5_0_0;
 wire [8:0] x5_0_0;
 wire [8:0] x4_0_0;
 // Assign Input to edge PEs
Delay000000002A  u_0000000007_Delay000000002A(.i_data(Inx5_0_0), .o_data(x5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000040  u_0000000003_Delay0000000040(.i_data(Inx4_0_0), .o_data(x4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000005D  u_0000000001_PEinterone000000005D(.o_data_m5(Outm5_0_0), .i_clk(i_clk), .i_data_x5(x5_0_0), .i_data_x4(x4_0_0), .i_rst_n(i_rst_n));
 endmodule
