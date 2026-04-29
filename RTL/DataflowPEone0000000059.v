 module DataflowPEone0000000059 (
  InC54_0_0,
  Inm4_0_0,
  InC55_0_0,
  Ind22_0_0,
  Inv_sig31_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC54_0_0;
 input [8:0] Inm4_0_0;
 input [8:0] InC55_0_0;
 input [8:0] Ind22_0_0;
 input [8:0] Inv_sig31_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C54_0_0;
 wire [8:0] m4_0_0;
 wire [8:0] C55_0_0;
 wire [8:0] d22_0_0;
 wire [8:0] v_sig31_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000223_Delay0000000001(.i_data(InC54_0_0), .o_data(C54_0_0));
Delay000000004A  u_0000000001_Delay000000004A(.i_data(Inm4_0_0), .o_data(m4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000224_Delay0000000001(.i_data(InC55_0_0), .o_data(C55_0_0));
Delay0000000028  u_0000000003_Delay0000000028(.i_data(Ind22_0_0), .o_data(d22_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000004B  u_0000000001_Delay000000004B(.i_data(Inv_sig31_0_0), .o_data(v_sig31_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000059  u_0000000001_PEinterone0000000059(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C54(C54_0_0), .i_data_m4(m4_0_0), .i_data_C55(C55_0_0), .i_data_d22(d22_0_0), .i_data_v_sig31(v_sig31_0_0), .i_rst_n(i_rst_n));
 endmodule
