 module DataflowPEone000000002A (
  InC19_0_0,
  Ind8_0_0,
  InC20_0_0,
  Inv6_0_0,
  InC21_0_0,
  Inv7_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC19_0_0;
 input [8:0] Ind8_0_0;
 input [8:0] InC20_0_0;
 input [8:0] Inv6_0_0;
 input [8:0] InC21_0_0;
 input [8:0] Inv7_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C19_0_0;
 wire [8:0] d8_0_0;
 wire [8:0] C20_0_0;
 wire [8:0] v6_0_0;
 wire [8:0] C21_0_0;
 wire [8:0] v7_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000198_Delay0000000001(.i_data(InC19_0_0), .o_data(C19_0_0));
Delay000000001F  u_0000000002_Delay000000001F(.i_data(Ind8_0_0), .o_data(d8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000199_Delay0000000001(.i_data(InC20_0_0), .o_data(C20_0_0));
Delay0000000039  u_0000000001_Delay0000000039(.i_data(Inv6_0_0), .o_data(v6_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000019A_Delay0000000001(.i_data(InC21_0_0), .o_data(C21_0_0));
Delay000000001C  u_0000000003_Delay000000001C(.i_data(Inv7_0_0), .o_data(v7_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002A  u_0000000001_PEinterone000000002A(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C19(C19_0_0), .i_data_d8(d8_0_0), .i_data_C20(C20_0_0), .i_data_v6(v6_0_0), .i_data_C21(C21_0_0), .i_data_v7(v7_0_0), .i_rst_n(i_rst_n));
 endmodule
