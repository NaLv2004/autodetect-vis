 module DataflowPEone0000000041 (
  InC38_0_0,
  Ind15_0_0,
  Inv_sig19_0_0,
  InC39_0_0,
  Inv11_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC38_0_0;
 input [8:0] Ind15_0_0;
 input [8:0] Inv_sig19_0_0;
 input [8:0] InC39_0_0;
 input [8:0] Inv11_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C38_0_0;
 wire [8:0] d15_0_0;
 wire [8:0] v_sig19_0_0;
 wire [8:0] C39_0_0;
 wire [8:0] v11_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001FF_Delay0000000001(.i_data(InC38_0_0), .o_data(C38_0_0));
Delay0000000047  u_0000000001_Delay0000000047(.i_data(Ind15_0_0), .o_data(d15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000039  u_0000000002_Delay0000000039(.i_data(Inv_sig19_0_0), .o_data(v_sig19_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000200_Delay0000000001(.i_data(InC39_0_0), .o_data(C39_0_0));
Delay0000000020  u_0000000003_Delay0000000020(.i_data(Inv11_0_0), .o_data(v11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000041  u_0000000001_PEinterone0000000041(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C38(C38_0_0), .i_data_d15(d15_0_0), .i_data_v_sig19(v_sig19_0_0), .i_data_C39(C39_0_0), .i_data_v11(v11_0_0), .i_rst_n(i_rst_n));
 endmodule
