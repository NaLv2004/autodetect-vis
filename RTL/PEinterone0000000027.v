 module PEinterone0000000027 (
  i_data_C28,
  i_data_v9,
  i_data_C29,
  i_data_C30,
  i_data_v10,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C28;
 input wire [8:0] i_data_v9;
 input wire [8:0] i_data_C29;
 input wire [8:0] i_data_C30;
 input wire [8:0] i_data_v10;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C28;
 assign data_C28= i_data_C28;
 wire [8:0] data_v9;
 assign data_v9= i_data_v9;
 wire [8:0] data_C29;
 assign data_C29= i_data_C29;
 wire [8:0] data_C30;
 assign data_C30= i_data_C30;
 wire [8:0] data_v10;
 assign data_v10= i_data_v10;
 wire [8:0] data_d_C28v9;
Mul0000000003  u_0000000039_Mul0000000003(.i_data_1(data_C28), .i_data_2(data_v9), .o_data(data_d_C28v9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C29v9;
Mul0000000003  u_000000003A_Mul0000000003(.i_data_1(data_C29), .i_data_2(data_v9), .o_data(data_d_C29v9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C30v10;
Mul0000000003  u_000000003B_Mul0000000003(.i_data_1(data_C30), .i_data_2(data_v10), .o_data(data_d_C30v10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_000000001A_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C28v9;
 assign data_tree[26:18] = data_d_C29v9;
 assign data_tree[35:27] = data_d_C30v10;
AddSubTree0000000006  u_0000000002_AddSubTree0000000006(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
