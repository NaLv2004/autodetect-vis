 module DataflowPEone0000000058 (
  InC53_0_0,
  Inv_sig28_0_0,
  Inv_sig29_0_0,
  Inv_sig30_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC53_0_0;
 input [8:0] Inv_sig28_0_0;
 input [8:0] Inv_sig29_0_0;
 input [8:0] Inv_sig30_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C53_0_0;
 wire [8:0] v_sig28_0_0;
 wire [8:0] v_sig29_0_0;
 wire [8:0] v_sig30_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000222_Delay0000000001(.i_data(InC53_0_0), .o_data(C53_0_0));
Delay0000000025  u_0000000005_Delay0000000025(.i_data(Inv_sig28_0_0), .o_data(v_sig28_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000023  u_0000000005_Delay0000000023(.i_data(Inv_sig29_0_0), .o_data(v_sig29_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000003A  u_0000000004_Delay000000003A(.i_data(Inv_sig30_0_0), .o_data(v_sig30_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000058  u_0000000001_PEinterone0000000058(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C53(C53_0_0), .i_data_v_sig28(v_sig28_0_0), .i_data_v_sig29(v_sig29_0_0), .i_data_v_sig30(v_sig30_0_0), .i_rst_n(i_rst_n));
 endmodule
