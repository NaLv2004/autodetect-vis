 module DataflowPEone0000000045 (
  InC44_0_0,
  Inv12_0_0,
  Inv_sig25_0_0,
  InC45_0_0,
  Inv13_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC44_0_0;
 input [8:0] Inv12_0_0;
 input [8:0] Inv_sig25_0_0;
 input [8:0] InC45_0_0;
 input [8:0] Inv13_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C44_0_0;
 wire [8:0] v12_0_0;
 wire [8:0] v_sig25_0_0;
 wire [8:0] C45_0_0;
 wire [8:0] v13_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000207_Delay0000000001(.i_data(InC44_0_0), .o_data(C44_0_0));
Delay000000002A  u_0000000004_Delay000000002A(.i_data(Inv12_0_0), .o_data(v12_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000026  u_0000000006_Delay0000000026(.i_data(Inv_sig25_0_0), .o_data(v_sig25_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000208_Delay0000000001(.i_data(InC45_0_0), .o_data(C45_0_0));
Delay0000000027  u_0000000005_Delay0000000027(.i_data(Inv13_0_0), .o_data(v13_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000045  u_0000000001_PEinterone0000000045(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C44(C44_0_0), .i_data_v12(v12_0_0), .i_data_v_sig25(v_sig25_0_0), .i_data_C45(C45_0_0), .i_data_v13(v13_0_0), .i_rst_n(i_rst_n));
 endmodule
