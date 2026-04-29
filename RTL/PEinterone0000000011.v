 module PEinterone0000000011 (
  i_data_x1,
  i_data_C5,
  i_data_d3,
  i_data_C6,
  i_data_v2,
  i_data_C7,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x1;
 input wire [8:0] i_data_C5;
 input wire [8:0] i_data_d3;
 input wire [8:0] i_data_C6;
 input wire [8:0] i_data_v2;
 input wire [8:0] i_data_C7;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x1;
 assign data_x1= i_data_x1;
 wire [8:0] data_C5;
 assign data_C5= i_data_C5;
 wire [8:0] data_d3;
 assign data_d3= i_data_d3;
 wire [8:0] data_C6;
 assign data_C6= i_data_C6;
 wire [8:0] data_v2;
 assign data_v2= i_data_v2;
 wire [8:0] data_C7;
 assign data_C7= i_data_C7;
 wire [8:0] data_d_C5d3;
Mul0000000003  u_0000000012_Mul0000000003(.i_data_1(data_C5), .i_data_2(data_d3), .o_data(data_d_C5d3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C6v2;
Mul0000000003  u_0000000013_Mul0000000003(.i_data_1(data_C6), .i_data_2(data_v2), .o_data(data_d_C6v2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C7d3;
Mul0000000003  u_0000000014_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_d3), .o_data(data_d_C7d3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x1;
FxMatch0000000006  u_0000000007_FxMatch0000000006(.i_data(data_x1), .o_data(data_d_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x1;
 assign data_tree[17:9] = data_d_C5d3;
 assign data_tree[26:18] = data_d_C6v2;
 assign data_tree[35:27] = data_d_C7d3;
AddSubTree0000000004  u_0000000001_AddSubTree0000000004(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
