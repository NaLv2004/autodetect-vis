 module DataflowPEone0000000048 (
  Iny_0_0,
  Inb17_0_0,
 Outr4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Iny_0_0;
 input [8:0] Inb17_0_0;
  // Output Signals
 output [8:0] Outr4_0_0;
 wire [8:0] y_0_0;
 wire [8:0] b17_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000020A_Delay0000000001(.i_data(Iny_0_0), .o_data(y_0_0));
Delay0000000001  u_000000020B_Delay0000000001(.i_data(Inb17_0_0), .o_data(b17_0_0));
PEinterone0000000048  u_0000000001_PEinterone0000000048(.o_data_r4(Outr4_0_0), .i_clk(i_clk), .i_data_y(y_0_0), .i_data_b17(b17_0_0), .i_rst_n(i_rst_n));
 endmodule
