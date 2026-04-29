 module DataflowPEone0000000040 (
  InC35_0_0,
  Inv_sig18_0_0,
  InC36_0_0,
  Inv10_0_0,
  InC37_0_0,
  Ind15_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC35_0_0;
 input [8:0] Inv_sig18_0_0;
 input [8:0] InC36_0_0;
 input [8:0] Inv10_0_0;
 input [8:0] InC37_0_0;
 input [8:0] Ind15_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C35_0_0;
 wire [8:0] v_sig18_0_0;
 wire [8:0] C36_0_0;
 wire [8:0] v10_0_0;
 wire [8:0] C37_0_0;
 wire [8:0] d15_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001FC_Delay0000000001(.i_data(InC35_0_0), .o_data(C35_0_0));
Delay0000000046  u_0000000001_Delay0000000046(.i_data(Inv_sig18_0_0), .o_data(v_sig18_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001FD_Delay0000000001(.i_data(InC36_0_0), .o_data(C36_0_0));
Delay000000001E  u_0000000003_Delay000000001E(.i_data(Inv10_0_0), .o_data(v10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001FE_Delay0000000001(.i_data(InC37_0_0), .o_data(C37_0_0));
Delay0000000038  u_0000000003_Delay0000000038(.i_data(Ind15_0_0), .o_data(d15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000040  u_0000000001_PEinterone0000000040(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C35(C35_0_0), .i_data_v_sig18(v_sig18_0_0), .i_data_C36(C36_0_0), .i_data_v10(v10_0_0), .i_data_C37(C37_0_0), .i_data_d15(d15_0_0), .i_rst_n(i_rst_n));
 endmodule
