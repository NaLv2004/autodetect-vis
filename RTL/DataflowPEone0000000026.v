 module DataflowPEone0000000026 (
  InC26_0_0,
  Ind10_0_0,
  Inv_sig9_0_0,
  InC27_0_0,
  Inm3_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC26_0_0;
 input [8:0] Ind10_0_0;
 input [8:0] Inv_sig9_0_0;
 input [8:0] InC27_0_0;
 input [8:0] Inm3_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C26_0_0;
 wire [8:0] d10_0_0;
 wire [8:0] v_sig9_0_0;
 wire [8:0] C27_0_0;
 wire [8:0] m3_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000017F_Delay0000000001(.i_data(InC26_0_0), .o_data(C26_0_0));
Delay000000002B  u_0000000003_Delay000000002B(.i_data(Ind10_0_0), .o_data(d10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000012  u_0000000002_Delay0000000012(.i_data(Inv_sig9_0_0), .o_data(v_sig9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000180_Delay0000000001(.i_data(InC27_0_0), .o_data(C27_0_0));
Delay0000000030  u_0000000001_Delay0000000030(.i_data(Inm3_0_0), .o_data(m3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000026  u_0000000001_PEinterone0000000026(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C26(C26_0_0), .i_data_d10(d10_0_0), .i_data_v_sig9(v_sig9_0_0), .i_data_C27(C27_0_0), .i_data_m3(m3_0_0), .i_rst_n(i_rst_n));
 endmodule
