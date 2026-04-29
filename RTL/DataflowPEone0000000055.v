 module DataflowPEone0000000055 (
  Inx4_0_0,
  InC47_0_0,
  Inv14_0_0,
  InC48_0_0,
  Ind18_0_0,
  InC49_0_0,
  Ind19_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] Inx4_0_0;
 input [8:0] InC47_0_0;
 input [8:0] Inv14_0_0;
 input [8:0] InC48_0_0;
 input [8:0] Ind18_0_0;
 input [8:0] InC49_0_0;
 input [8:0] Ind19_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] x4_0_0;
 wire [8:0] C47_0_0;
 wire [8:0] v14_0_0;
 wire [8:0] C48_0_0;
 wire [8:0] d18_0_0;
 wire [8:0] C49_0_0;
 wire [8:0] d19_0_0;
 // Assign Input to edge PEs
Delay0000000037  u_0000000003_Delay0000000037(.i_data(Inx4_0_0), .o_data(x4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000219_Delay0000000001(.i_data(InC47_0_0), .o_data(C47_0_0));
Delay0000000034  u_0000000002_Delay0000000034(.i_data(Inv14_0_0), .o_data(v14_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000021A_Delay0000000001(.i_data(InC48_0_0), .o_data(C48_0_0));
Delay000000001C  u_0000000004_Delay000000001C(.i_data(Ind18_0_0), .o_data(d18_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000021B_Delay0000000001(.i_data(InC49_0_0), .o_data(C49_0_0));
Delay000000001B  u_0000000003_Delay000000001B(.i_data(Ind19_0_0), .o_data(d19_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000055  u_0000000001_PEinterone0000000055(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_x4(x4_0_0), .i_data_C47(C47_0_0), .i_data_v14(v14_0_0), .i_data_C48(C48_0_0), .i_data_d18(d18_0_0), .i_data_C49(C49_0_0), .i_data_d19(d19_0_0), .i_rst_n(i_rst_n));
 endmodule
