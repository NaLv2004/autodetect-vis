 module DataflowPEone0000000004 (
  InC3_0_0,
  Ind1_0_0,
  InC4_0_0,
  Inv1_0_0,
 Outx1_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC3_0_0;
 input [8:0] Ind1_0_0;
 input [8:0] InC4_0_0;
 input [8:0] Inv1_0_0;
  // Output Signals
 output [8:0] Outx1_0_0;
 wire [8:0] C3_0_0;
 wire [8:0] d1_0_0;
 wire [8:0] C4_0_0;
 wire [8:0] v1_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000087_Delay0000000001(.i_data(InC3_0_0), .o_data(C3_0_0));
Delay0000000010  u_0000000001_Delay0000000010(.i_data(Ind1_0_0), .o_data(d1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000088_Delay0000000001(.i_data(InC4_0_0), .o_data(C4_0_0));
Delay0000000011  u_0000000001_Delay0000000011(.i_data(Inv1_0_0), .o_data(v1_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000004  u_0000000001_PEinterone0000000004(.o_data_x1(Outx1_0_0), .i_clk(i_clk), .i_data_C3(C3_0_0), .i_data_d1(d1_0_0), .i_data_C4(C4_0_0), .i_data_v1(v1_0_0), .i_rst_n(i_rst_n));
 endmodule
