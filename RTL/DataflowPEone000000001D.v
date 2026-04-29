 module DataflowPEone000000001D (
  InC19_0_0,
  Inm2_0_0,
  InC20_0_0,
  Inv6_0_0,
  InC7_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC19_0_0;
 input [8:0] Inm2_0_0;
 input [8:0] InC20_0_0;
 input [8:0] Inv6_0_0;
 input [8:0] InC7_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C19_0_0;
 wire [8:0] m2_0_0;
 wire [8:0] C20_0_0;
 wire [8:0] v6_0_0;
 wire [8:0] C7_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000014F_Delay0000000001(.i_data(InC19_0_0), .o_data(C19_0_0));
Delay0000000028  u_0000000001_Delay0000000028(.i_data(Inm2_0_0), .o_data(m2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000150_Delay0000000001(.i_data(InC20_0_0), .o_data(C20_0_0));
Delay0000000029  u_0000000001_Delay0000000029(.i_data(Inv6_0_0), .o_data(v6_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000151_Delay0000000001(.i_data(InC7_0_0), .o_data(C7_0_0));
PEinterone000000001D  u_0000000001_PEinterone000000001D(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C19(C19_0_0), .i_data_m2(m2_0_0), .i_data_C20(C20_0_0), .i_data_v6(v6_0_0), .i_data_C7(C7_0_0), .i_rst_n(i_rst_n));
 endmodule
