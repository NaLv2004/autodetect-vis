 module DataflowPEone0000000013 (
  InC8_0_0,
  Inv_sig4_0_0,
  InC9_0_0,
  Ind4_0_0,
  Inv_sig5_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC8_0_0;
 input [8:0] Inv_sig4_0_0;
 input [8:0] InC9_0_0;
 input [8:0] Ind4_0_0;
 input [8:0] Inv_sig5_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] C8_0_0;
 wire [8:0] v_sig4_0_0;
 wire [8:0] C9_0_0;
 wire [8:0] d4_0_0;
 wire [8:0] v_sig5_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000FC_Delay0000000001(.i_data(InC8_0_0), .o_data(C8_0_0));
Delay000000001A  u_0000000002_Delay000000001A(.i_data(Inv_sig4_0_0), .o_data(v_sig4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000000FD_Delay0000000001(.i_data(InC9_0_0), .o_data(C9_0_0));
Delay000000001D  u_0000000001_Delay000000001D(.i_data(Ind4_0_0), .o_data(d4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001B  u_0000000002_Delay000000001B(.i_data(Inv_sig5_0_0), .o_data(v_sig5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000013  u_0000000001_PEinterone0000000013(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_C8(C8_0_0), .i_data_v_sig4(v_sig4_0_0), .i_data_C9(C9_0_0), .i_data_d4(d4_0_0), .i_data_v_sig5(v_sig5_0_0), .i_rst_n(i_rst_n));
 endmodule
