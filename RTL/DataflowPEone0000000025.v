 module DataflowPEone0000000025 (
  Inx3_0_0,
  InC23_0_0,
  Inv8_0_0,
  InC24_0_0,
  Ind9_0_0,
  InC25_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx3_0_0;
 input [8:0] InC23_0_0;
 input [8:0] Inv8_0_0;
 input [8:0] InC24_0_0;
 input [8:0] Ind9_0_0;
 input [8:0] InC25_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] x3_0_0;
 wire [8:0] C23_0_0;
 wire [8:0] v8_0_0;
 wire [8:0] C24_0_0;
 wire [8:0] d9_0_0;
 wire [8:0] C25_0_0;
 // Assign Input to edge PEs
Delay000000002F  u_0000000001_Delay000000002F(.i_data(Inx3_0_0), .o_data(x3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000017C_Delay0000000001(.i_data(InC23_0_0), .o_data(C23_0_0));
Delay0000000013  u_0000000004_Delay0000000013(.i_data(Inv8_0_0), .o_data(v8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000017D_Delay0000000001(.i_data(InC24_0_0), .o_data(C24_0_0));
Delay0000000029  u_0000000002_Delay0000000029(.i_data(Ind9_0_0), .o_data(d9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000017E_Delay0000000001(.i_data(InC25_0_0), .o_data(C25_0_0));
PEinterone0000000025  u_0000000001_PEinterone0000000025(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_x3(x3_0_0), .i_data_C23(C23_0_0), .i_data_v8(v8_0_0), .i_data_C24(C24_0_0), .i_data_d9(d9_0_0), .i_data_C25(C25_0_0), .i_rst_n(i_rst_n));
 endmodule
