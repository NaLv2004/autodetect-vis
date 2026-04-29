 module PEinterone0000000046 (
  i_data_C46,
  i_data_v11,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C46;
 input wire [8:0] i_data_v11;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C46;
 assign data_C46= i_data_C46;
 wire [8:0] data_v11;
 assign data_v11= i_data_v11;
 wire [8:0] data_d_C46v11;
Mul0000000002  u_000000006D_Mul0000000002(.i_data_1(data_C46), .i_data_2(data_v11), .o_data(data_d_C46v11), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000026_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C46v11;
AddSubTree0000000003  u_0000000009_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
