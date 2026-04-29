 module DataflowPEone0000000015 (
  InC12_0_0,
  Inv3_0_0,
  Inv_sig7_0_0,
  InC13_0_0,
  Ind6_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC12_0_0;
 input [8:0] Inv3_0_0;
 input [8:0] Inv_sig7_0_0;
 input [8:0] InC13_0_0;
 input [8:0] Ind6_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] C12_0_0;
 wire [8:0] v3_0_0;
 wire [8:0] v_sig7_0_0;
 wire [8:0] C13_0_0;
 wire [8:0] d6_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000100_Delay0000000001(.i_data(InC12_0_0), .o_data(C12_0_0));
Delay0000000021  u_0000000001_Delay0000000021(.i_data(Inv3_0_0), .o_data(v3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001F  u_0000000002_Delay000000001F(.i_data(Inv_sig7_0_0), .o_data(v_sig7_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000101_Delay0000000001(.i_data(InC13_0_0), .o_data(C13_0_0));
Delay0000000022  u_0000000001_Delay0000000022(.i_data(Ind6_0_0), .o_data(d6_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000015  u_0000000001_PEinterone0000000015(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_C12(C12_0_0), .i_data_v3(v3_0_0), .i_data_v_sig7(v_sig7_0_0), .i_data_C13(C13_0_0), .i_data_d6(d6_0_0), .i_rst_n(i_rst_n));
 endmodule
