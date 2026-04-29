 module DataflowPEone0000000029 (
  Inx2_0_0,
  InC17_0_0,
  Ind8_0_0,
  InC18_0_0,
  Ind9_0_0,
  Inv_sig10_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx2_0_0;
 input [8:0] InC17_0_0;
 input [8:0] Ind8_0_0;
 input [8:0] InC18_0_0;
 input [8:0] Ind9_0_0;
 input [8:0] Inv_sig10_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] x2_0_0;
 wire [8:0] C17_0_0;
 wire [8:0] d8_0_0;
 wire [8:0] C18_0_0;
 wire [8:0] d9_0_0;
 wire [8:0] v_sig10_0_0;
 // Assign Input to edge PEs
Delay0000000038  u_0000000001_Delay0000000038(.i_data(Inx2_0_0), .o_data(x2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000196_Delay0000000001(.i_data(InC17_0_0), .o_data(C17_0_0));
Delay0000000036  u_0000000002_Delay0000000036(.i_data(Ind8_0_0), .o_data(d8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000197_Delay0000000001(.i_data(InC18_0_0), .o_data(C18_0_0));
Delay000000001C  u_0000000002_Delay000000001C(.i_data(Ind9_0_0), .o_data(d9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001D  u_0000000002_Delay000000001D(.i_data(Inv_sig10_0_0), .o_data(v_sig10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000029  u_0000000001_PEinterone0000000029(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_x2(x2_0_0), .i_data_C17(C17_0_0), .i_data_d8(d8_0_0), .i_data_C18(C18_0_0), .i_data_d9(d9_0_0), .i_data_v_sig10(v_sig10_0_0), .i_rst_n(i_rst_n));
 endmodule
