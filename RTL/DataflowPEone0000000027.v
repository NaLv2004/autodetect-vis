 module DataflowPEone0000000027 (
  InC28_0_0,
  Inv9_0_0,
  InC29_0_0,
  InC30_0_0,
  Inv10_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC28_0_0;
 input [8:0] Inv9_0_0;
 input [8:0] InC29_0_0;
 input [8:0] InC30_0_0;
 input [8:0] Inv10_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C28_0_0;
 wire [8:0] v9_0_0;
 wire [8:0] C29_0_0;
 wire [8:0] C30_0_0;
 wire [8:0] v10_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000181_Delay0000000001(.i_data(InC28_0_0), .o_data(C28_0_0));
Delay0000000031  u_0000000001_Delay0000000031(.i_data(Inv9_0_0), .o_data(v9_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000182_Delay0000000001(.i_data(InC29_0_0), .o_data(C29_0_0));
Delay0000000001  u_0000000183_Delay0000000001(.i_data(InC30_0_0), .o_data(C30_0_0));
Delay000000002B  u_0000000004_Delay000000002B(.i_data(Inv10_0_0), .o_data(v10_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000027  u_0000000001_PEinterone0000000027(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C28(C28_0_0), .i_data_v9(v9_0_0), .i_data_C29(C29_0_0), .i_data_C30(C30_0_0), .i_data_v10(v10_0_0), .i_rst_n(i_rst_n));
 endmodule
