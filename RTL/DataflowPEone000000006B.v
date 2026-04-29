 module DataflowPEone000000006B (
  Inx5_0_0,
  InC61_0_0,
  Ind23_0_0,
  InC62_0_0,
  Inv18_0_0,
  InC63_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx5_0_0;
 input [8:0] InC61_0_0;
 input [8:0] Ind23_0_0;
 input [8:0] InC62_0_0;
 input [8:0] Inv18_0_0;
 input [8:0] InC63_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] x5_0_0;
 wire [8:0] C61_0_0;
 wire [8:0] d23_0_0;
 wire [8:0] C62_0_0;
 wire [8:0] v18_0_0;
 wire [8:0] C63_0_0;
 // Assign Input to edge PEs
Delay0000000037  u_0000000004_Delay0000000037(.i_data(Inx5_0_0), .o_data(x5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000023A_Delay0000000001(.i_data(InC61_0_0), .o_data(C61_0_0));
Delay000000001C  u_0000000005_Delay000000001C(.i_data(Ind23_0_0), .o_data(d23_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000023B_Delay0000000001(.i_data(InC62_0_0), .o_data(C62_0_0));
Delay0000000034  u_0000000004_Delay0000000034(.i_data(Inv18_0_0), .o_data(v18_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000023C_Delay0000000001(.i_data(InC63_0_0), .o_data(C63_0_0));
PEinterone000000006B  u_0000000001_PEinterone000000006B(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_x5(x5_0_0), .i_data_C61(C61_0_0), .i_data_d23(d23_0_0), .i_data_C62(C62_0_0), .i_data_v18(v18_0_0), .i_data_C63(C63_0_0), .i_rst_n(i_rst_n));
 endmodule
