 module DataflowPEone0000000044 (
  InC42_0_0,
  Inv_sig23_0_0,
  InC43_0_0,
  Ind15_0_0,
  Inv_sig24_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC42_0_0;
 input [8:0] Inv_sig23_0_0;
 input [8:0] InC43_0_0;
 input [8:0] Ind15_0_0;
 input [8:0] Inv_sig24_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C42_0_0;
 wire [8:0] v_sig23_0_0;
 wire [8:0] C43_0_0;
 wire [8:0] d15_0_0;
 wire [8:0] v_sig24_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000205_Delay0000000001(.i_data(InC42_0_0), .o_data(C42_0_0));
Delay0000000026  u_0000000005_Delay0000000026(.i_data(Inv_sig23_0_0), .o_data(v_sig23_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000206_Delay0000000001(.i_data(InC43_0_0), .o_data(C43_0_0));
Delay000000003C  u_0000000002_Delay000000003C(.i_data(Ind15_0_0), .o_data(d15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000027  u_0000000004_Delay0000000027(.i_data(Inv_sig24_0_0), .o_data(v_sig24_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000044  u_0000000001_PEinterone0000000044(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C42(C42_0_0), .i_data_v_sig23(v_sig23_0_0), .i_data_C43(C43_0_0), .i_data_d15(d15_0_0), .i_data_v_sig24(v_sig24_0_0), .i_rst_n(i_rst_n));
 endmodule
