 module PEinterone0000000042 (
  i_data_C40,
  i_data_m3,
  i_data_C41,
  i_data_d16,
  i_data_v_sig20,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C40;
 input wire [8:0] i_data_m3;
 input wire [8:0] i_data_C41;
 input wire [8:0] i_data_d16;
 input wire [8:0] i_data_v_sig20;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C40;
 assign data_C40= i_data_C40;
 wire [8:0] data_m3;
 assign data_m3= i_data_m3;
 wire [8:0] data_C41;
 assign data_C41= i_data_C41;
 wire [8:0] data_d16;
 assign data_d16= i_data_d16;
 wire [8:0] data_v_sig20;
 assign data_v_sig20= i_data_v_sig20;
 wire [8:0] data_d_C40m3;
Mul0000000002  u_0000000061_Mul0000000002(.i_data_1(data_C40), .i_data_2(data_m3), .o_data(data_d_C40m3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C41d16;
Mul0000000002  u_0000000062_Mul0000000002(.i_data_1(data_C41), .i_data_2(data_d16), .o_data(data_d_C41d16), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C41v_sig20;
Mul0000000002  u_0000000063_Mul0000000002(.i_data_1(data_C41), .i_data_2(data_v_sig20), .o_data(data_d_C41v_sig20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000022_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C40m3;
 assign data_tree[26:18] = data_d_C41d16;
 assign data_tree[35:27] = data_d_C41v_sig20;
AddSubTree0000000005  u_0000000005_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
