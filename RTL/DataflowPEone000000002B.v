 module DataflowPEone000000002B (
  InC22_0_0,
  Inv8_0_0,
  Inv_sig11_0_0,
  InC23_0_0,
  Ind10_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC22_0_0;
 input [8:0] Inv8_0_0;
 input [8:0] Inv_sig11_0_0;
 input [8:0] InC23_0_0;
 input [8:0] Ind10_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C22_0_0;
 wire [8:0] v8_0_0;
 wire [8:0] v_sig11_0_0;
 wire [8:0] C23_0_0;
 wire [8:0] d10_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000019B_Delay0000000001(.i_data(InC22_0_0), .o_data(C22_0_0));
Delay000000003A  u_0000000001_Delay000000003A(.i_data(Inv8_0_0), .o_data(v8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000020  u_0000000002_Delay0000000020(.i_data(Inv_sig11_0_0), .o_data(v_sig11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000019C_Delay0000000001(.i_data(InC23_0_0), .o_data(C23_0_0));
Delay0000000023  u_0000000002_Delay0000000023(.i_data(Ind10_0_0), .o_data(d10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002B  u_0000000001_PEinterone000000002B(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C22(C22_0_0), .i_data_v8(v8_0_0), .i_data_v_sig11(v_sig11_0_0), .i_data_C23(C23_0_0), .i_data_d10(d10_0_0), .i_rst_n(i_rst_n));
 endmodule
