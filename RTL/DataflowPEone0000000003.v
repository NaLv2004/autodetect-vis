 module DataflowPEone0000000003 (
  Inx0_0_0,
  InC1_0_0,
  Ind2_0_0,
  Inv_sig1_0_0,
  InC2_0_0,
  Ind1_0_0,
 Outx1_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx0_0_0;
 input [8:0] InC1_0_0;
 input [8:0] Ind2_0_0;
 input [8:0] Inv_sig1_0_0;
 input [8:0] InC2_0_0;
 input [8:0] Ind1_0_0;
  // Output Signals
 output [8:0] Outx1_0_0;
 wire [8:0] x0_0_0;
 wire [8:0] C1_0_0;
 wire [8:0] d2_0_0;
 wire [8:0] v_sig1_0_0;
 wire [8:0] C2_0_0;
 wire [8:0] d1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000084_Delay0000000001(.i_data(Inx0_0_0), .o_data(x0_0_0));
Delay0000000001  u_0000000085_Delay0000000001(.i_data(InC1_0_0), .o_data(C1_0_0));
Delay000000000C  u_0000000001_Delay000000000C(.i_data(Ind2_0_0), .o_data(d2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000000D  u_0000000001_Delay000000000D(.i_data(Inv_sig1_0_0), .o_data(v_sig1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000086_Delay0000000001(.i_data(InC2_0_0), .o_data(C2_0_0));
Delay000000000E  u_0000000001_Delay000000000E(.i_data(Ind1_0_0), .o_data(d1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000003  u_0000000001_PEinterone0000000003(.o_data_x1(Outx1_0_0), .i_clk(i_clk), .i_data_x0(x0_0_0), .i_data_C1(C1_0_0), .i_data_d2(d2_0_0), .i_data_v_sig1(v_sig1_0_0), .i_data_C2(C2_0_0), .i_data_d1(d1_0_0), .i_rst_n(i_rst_n));
 endmodule
