 module PEinterone000000001E (
  i_data_C21,
  i_data_v7,
  i_data_C22,
  i_data_d8,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C21;
 input wire [8:0] i_data_v7;
 input wire [8:0] i_data_C22;
 input wire [8:0] i_data_d8;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C21;
 assign data_C21= i_data_C21;
 wire [8:0] data_v7;
 assign data_v7= i_data_v7;
 wire [8:0] data_C22;
 assign data_C22= i_data_C22;
 wire [8:0] data_d8;
 assign data_d8= i_data_d8;
 wire [8:0] data_d_C21v7;
Mul0000000003  u_000000002D_Mul0000000003(.i_data_1(data_C21), .i_data_2(data_v7), .o_data(data_d_C21v7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C22d8;
Mul0000000003  u_000000002E_Mul0000000003(.i_data_1(data_C22), .i_data_2(data_d8), .o_data(data_d_C22d8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000013_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [26:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C21v7;
 assign data_tree[26:18] = data_d_C22d8;
AddSubTree0000000009  u_0000000001_AddSubTree0000000009(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
