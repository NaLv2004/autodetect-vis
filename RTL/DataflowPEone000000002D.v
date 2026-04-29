 module DataflowPEone000000002D (
  InC7_0_0,
  Inv_sig14_0_0,
  Inv_sig15_0_0,
  InC24_0_0,
  Inm2_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC7_0_0;
 input [8:0] Inv_sig14_0_0;
 input [8:0] Inv_sig15_0_0;
 input [8:0] InC24_0_0;
 input [8:0] Inm2_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C7_0_0;
 wire [8:0] v_sig14_0_0;
 wire [8:0] v_sig15_0_0;
 wire [8:0] C24_0_0;
 wire [8:0] m2_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000019F_Delay0000000001(.i_data(InC7_0_0), .o_data(C7_0_0));
Delay0000000024  u_0000000002_Delay0000000024(.i_data(Inv_sig14_0_0), .o_data(v_sig14_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000021  u_0000000003_Delay0000000021(.i_data(Inv_sig15_0_0), .o_data(v_sig15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001A0_Delay0000000001(.i_data(InC24_0_0), .o_data(C24_0_0));
Delay000000003B  u_0000000001_Delay000000003B(.i_data(Inm2_0_0), .o_data(m2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002D  u_0000000001_PEinterone000000002D(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C7(C7_0_0), .i_data_v_sig14(v_sig14_0_0), .i_data_v_sig15(v_sig15_0_0), .i_data_C24(C24_0_0), .i_data_m2(m2_0_0), .i_rst_n(i_rst_n));
 endmodule
