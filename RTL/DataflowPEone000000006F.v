 module DataflowPEone000000006F (
  InC6_0_0,
  Inv19_0_0,
  Inv_sig39_0_0,
  InC68_0_0,
  Ind25_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC6_0_0;
 input [8:0] Inv19_0_0;
 input [8:0] Inv_sig39_0_0;
 input [8:0] InC68_0_0;
 input [8:0] Ind25_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C6_0_0;
 wire [8:0] v19_0_0;
 wire [8:0] v_sig39_0_0;
 wire [8:0] C68_0_0;
 wire [8:0] d25_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000242_Delay0000000001(.i_data(InC6_0_0), .o_data(C6_0_0));
Delay0000000025  u_0000000006_Delay0000000025(.i_data(Inv19_0_0), .o_data(v19_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000003A  u_0000000007_Delay000000003A(.i_data(Inv_sig39_0_0), .o_data(v_sig39_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000243_Delay0000000001(.i_data(InC68_0_0), .o_data(C68_0_0));
Delay000000003B  u_0000000002_Delay000000003B(.i_data(Ind25_0_0), .o_data(d25_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000006F  u_0000000001_PEinterone000000006F(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C6(C6_0_0), .i_data_v19(v19_0_0), .i_data_v_sig39(v_sig39_0_0), .i_data_C68(C68_0_0), .i_data_d25(d25_0_0), .i_rst_n(i_rst_n));
 endmodule
