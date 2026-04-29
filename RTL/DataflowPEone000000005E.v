 module DataflowPEone000000005E (
  Iny_0_0,
  Inb22_0_0,
 Outr5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Iny_0_0;
 input [8:0] Inb22_0_0;
  // Output Signals
 output [8:0] Outr5_0_0;
 wire [8:0] y_0_0;
 wire [8:0] b22_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000022A_Delay0000000001(.i_data(Iny_0_0), .o_data(y_0_0));
Delay0000000001  u_000000022B_Delay0000000001(.i_data(Inb22_0_0), .o_data(b22_0_0));
PEinterone000000005E  u_0000000001_PEinterone000000005E(.o_data_r5(Outr5_0_0), .i_clk(i_clk), .i_data_y(y_0_0), .i_data_b22(b22_0_0), .i_rst_n(i_rst_n));
 endmodule
