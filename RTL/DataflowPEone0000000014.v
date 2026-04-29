 module DataflowPEone0000000014 (
  InC10_0_0,
  Ind4_0_0,
  Inv_sig6_0_0,
  InC11_0_0,
  Inm1_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC10_0_0;
 input [8:0] Ind4_0_0;
 input [8:0] Inv_sig6_0_0;
 input [8:0] InC11_0_0;
 input [8:0] Inm1_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] C10_0_0;
 wire [8:0] d4_0_0;
 wire [8:0] v_sig6_0_0;
 wire [8:0] C11_0_0;
 wire [8:0] m1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000FE_Delay0000000001(.i_data(InC10_0_0), .o_data(C10_0_0));
Delay000000001E  u_0000000001_Delay000000001E(.i_data(Ind4_0_0), .o_data(d4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001F  u_0000000001_Delay000000001F(.i_data(Inv_sig6_0_0), .o_data(v_sig6_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000000FF_Delay0000000001(.i_data(InC11_0_0), .o_data(C11_0_0));
Delay0000000020  u_0000000001_Delay0000000020(.i_data(Inm1_0_0), .o_data(m1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000014  u_0000000001_PEinterone0000000014(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_C10(C10_0_0), .i_data_d4(d4_0_0), .i_data_v_sig6(v_sig6_0_0), .i_data_C11(C11_0_0), .i_data_m1(m1_0_0), .i_rst_n(i_rst_n));
 endmodule
