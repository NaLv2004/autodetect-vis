 module DataflowPEone0000000020 (
  Iny_0_0,
  Inb8_0_0,
 Outr3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Iny_0_0;
 input [8:0] Inb8_0_0;
  // Output Signals
 output [8:0] Outr3_0_0;
 wire [8:0] y_0_0;
 wire [8:0] b8_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000174_Delay0000000001(.i_data(Iny_0_0), .o_data(y_0_0));
Delay0000000001  u_0000000175_Delay0000000001(.i_data(Inb8_0_0), .o_data(b8_0_0));
PEinterone0000000020  u_0000000001_PEinterone0000000020(.o_data_r3(Outr3_0_0), .i_clk(i_clk), .i_data_y(y_0_0), .i_data_b8(b8_0_0), .i_rst_n(i_rst_n));
 endmodule
