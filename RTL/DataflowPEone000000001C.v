 module DataflowPEone000000001C (
  Inx2_0_0,
  InC16_0_0,
  Inv5_0_0,
  InC17_0_0,
  Ind7_0_0,
  InC18_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx2_0_0;
 input [8:0] InC16_0_0;
 input [8:0] Inv5_0_0;
 input [8:0] InC17_0_0;
 input [8:0] Ind7_0_0;
 input [8:0] InC18_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] x2_0_0;
 wire [8:0] C16_0_0;
 wire [8:0] v5_0_0;
 wire [8:0] C17_0_0;
 wire [8:0] d7_0_0;
 wire [8:0] C18_0_0;
 // Assign Input to edge PEs
Delay0000000027  u_0000000001_Delay0000000027(.i_data(Inx2_0_0), .o_data(x2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000014C_Delay0000000001(.i_data(InC16_0_0), .o_data(C16_0_0));
Delay000000000E  u_0000000002_Delay000000000E(.i_data(Inv5_0_0), .o_data(v5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000014D_Delay0000000001(.i_data(InC17_0_0), .o_data(C17_0_0));
Delay0000000013  u_0000000003_Delay0000000013(.i_data(Ind7_0_0), .o_data(d7_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000014E_Delay0000000001(.i_data(InC18_0_0), .o_data(C18_0_0));
PEinterone000000001C  u_0000000001_PEinterone000000001C(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_x2(x2_0_0), .i_data_C16(C16_0_0), .i_data_v5(v5_0_0), .i_data_C17(C17_0_0), .i_data_d7(d7_0_0), .i_data_C18(C18_0_0), .i_rst_n(i_rst_n));
 endmodule
