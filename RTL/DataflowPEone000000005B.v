 module DataflowPEone000000005B (
  InC58_0_0,
  Inv15_0_0,
  InC59_0_0,
  Inv16_0_0,
  Inv_sig33_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC58_0_0;
 input [8:0] Inv15_0_0;
 input [8:0] InC59_0_0;
 input [8:0] Inv16_0_0;
 input [8:0] Inv_sig33_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C58_0_0;
 wire [8:0] v15_0_0;
 wire [8:0] C59_0_0;
 wire [8:0] v16_0_0;
 wire [8:0] v_sig33_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000227_Delay0000000001(.i_data(InC58_0_0), .o_data(C58_0_0));
Delay0000000029  u_0000000002_Delay0000000029(.i_data(Inv15_0_0), .o_data(v15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000228_Delay0000000001(.i_data(InC59_0_0), .o_data(C59_0_0));
Delay000000002A  u_0000000006_Delay000000002A(.i_data(Inv16_0_0), .o_data(v16_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000026  u_0000000007_Delay0000000026(.i_data(Inv_sig33_0_0), .o_data(v_sig33_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000005B  u_0000000001_PEinterone000000005B(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C58(C58_0_0), .i_data_v15(v15_0_0), .i_data_C59(C59_0_0), .i_data_v16(v16_0_0), .i_data_v_sig33(v_sig33_0_0), .i_rst_n(i_rst_n));
 endmodule
