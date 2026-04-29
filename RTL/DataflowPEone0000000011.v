 module DataflowPEone0000000011 (
  Inx1_0_0,
  InC5_0_0,
  Ind3_0_0,
  InC6_0_0,
  Inv2_0_0,
  InC7_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx1_0_0;
 input [8:0] InC5_0_0;
 input [8:0] Ind3_0_0;
 input [8:0] InC6_0_0;
 input [8:0] Inv2_0_0;
 input [8:0] InC7_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] x1_0_0;
 wire [8:0] C5_0_0;
 wire [8:0] d3_0_0;
 wire [8:0] C6_0_0;
 wire [8:0] v2_0_0;
 wire [8:0] C7_0_0;
 // Assign Input to edge PEs
Delay0000000018  u_0000000001_Delay0000000018(.i_data(Inx1_0_0), .o_data(x1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000000F8_Delay0000000001(.i_data(InC5_0_0), .o_data(C5_0_0));
Delay0000000019  u_0000000001_Delay0000000019(.i_data(Ind3_0_0), .o_data(d3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000000F9_Delay0000000001(.i_data(InC6_0_0), .o_data(C6_0_0));
Delay0000000017  u_0000000002_Delay0000000017(.i_data(Inv2_0_0), .o_data(v2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000000FA_Delay0000000001(.i_data(InC7_0_0), .o_data(C7_0_0));
PEinterone0000000011  u_0000000001_PEinterone0000000011(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_x1(x1_0_0), .i_data_C5(C5_0_0), .i_data_d3(d3_0_0), .i_data_C6(C6_0_0), .i_data_v2(v2_0_0), .i_data_C7(C7_0_0), .i_rst_n(i_rst_n));
 endmodule
