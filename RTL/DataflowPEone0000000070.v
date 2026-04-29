 module DataflowPEone0000000070 (
  InC68_0_0,
  Inv_sig40_0_0,
  InC69_0_0,
  Inv20_0_0,
  InC70_0_0,
  Ind27_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC68_0_0;
 input [8:0] Inv_sig40_0_0;
 input [8:0] InC69_0_0;
 input [8:0] Inv20_0_0;
 input [8:0] InC70_0_0;
 input [8:0] Ind27_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C68_0_0;
 wire [8:0] v_sig40_0_0;
 wire [8:0] C69_0_0;
 wire [8:0] v20_0_0;
 wire [8:0] C70_0_0;
 wire [8:0] d27_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000244_Delay0000000001(.i_data(InC68_0_0), .o_data(C68_0_0));
Delay0000000025  u_0000000007_Delay0000000025(.i_data(Inv_sig40_0_0), .o_data(v_sig40_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000245_Delay0000000001(.i_data(InC69_0_0), .o_data(C69_0_0));
Delay000000003E  u_0000000002_Delay000000003E(.i_data(Inv20_0_0), .o_data(v20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000246_Delay0000000001(.i_data(InC70_0_0), .o_data(C70_0_0));
Delay0000000028  u_0000000004_Delay0000000028(.i_data(Ind27_0_0), .o_data(d27_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000070  u_0000000001_PEinterone0000000070(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C68(C68_0_0), .i_data_v_sig40(v_sig40_0_0), .i_data_C69(C69_0_0), .i_data_v20(v20_0_0), .i_data_C70(C70_0_0), .i_data_d27(d27_0_0), .i_rst_n(i_rst_n));
 endmodule
