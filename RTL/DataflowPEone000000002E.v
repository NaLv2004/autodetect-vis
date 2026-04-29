 module DataflowPEone000000002E (
  InC25_0_0,
  Inv9_0_0,
  InC26_0_0,
  Ind10_0_0,
  Inv_sig16_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC25_0_0;
 input [8:0] Inv9_0_0;
 input [8:0] InC26_0_0;
 input [8:0] Ind10_0_0;
 input [8:0] Inv_sig16_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C25_0_0;
 wire [8:0] v9_0_0;
 wire [8:0] C26_0_0;
 wire [8:0] d10_0_0;
 wire [8:0] v_sig16_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001A1_Delay0000000001(.i_data(InC25_0_0), .o_data(C25_0_0));
Delay000000003C  u_0000000001_Delay000000003C(.i_data(Inv9_0_0), .o_data(v9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001A2_Delay0000000001(.i_data(InC26_0_0), .o_data(C26_0_0));
Delay000000003D  u_0000000001_Delay000000003D(.i_data(Ind10_0_0), .o_data(d10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000024  u_0000000003_Delay0000000024(.i_data(Inv_sig16_0_0), .o_data(v_sig16_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002E  u_0000000001_PEinterone000000002E(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C25(C25_0_0), .i_data_v9(v9_0_0), .i_data_C26(C26_0_0), .i_data_d10(d10_0_0), .i_data_v_sig16(v_sig16_0_0), .i_rst_n(i_rst_n));
 endmodule
