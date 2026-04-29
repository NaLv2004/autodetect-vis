 module PEinterone0000000004 (
  i_data_C3,
  i_data_d1,
  i_data_C4,
  i_data_v1,
  o_data_x1
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C3;
 input wire [8:0] i_data_d1;
 input wire [8:0] i_data_C4;
 input wire [8:0] i_data_v1;
 output wire [8:0] o_data_x1;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C3;
 assign data_C3= i_data_C3;
 wire [8:0] data_d1;
 assign data_d1= i_data_d1;
 wire [8:0] data_C4;
 assign data_C4= i_data_C4;
 wire [8:0] data_v1;
 assign data_v1= i_data_v1;
 wire [8:0] data_d_C3d1;
Mul0000000003  u_0000000006_Mul0000000003(.i_data_1(data_C3), .i_data_2(data_d1), .o_data(data_d_C3d1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C4v1;
Mul0000000003  u_0000000007_Mul0000000003(.i_data_1(data_C4), .i_data_2(data_v1), .o_data(data_d_C4v1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x1;
FxMatch0000000006  u_0000000002_FxMatch0000000006(.i_data(data_x1), .o_data(data_d_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [26:0] data_tree;
 assign data_tree[8:0] = data_d_x1;
 assign data_tree[17:9] = data_d_C3d1;
 assign data_tree[26:18] = data_d_C4v1;
AddSubTree0000000002  u_0000000001_AddSubTree0000000002(.i_data(data_tree), .o_data(o_data_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
