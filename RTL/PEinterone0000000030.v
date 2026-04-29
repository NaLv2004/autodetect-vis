 module PEinterone0000000030 (
  i_data_C29,
  i_data_d10,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C29;
 input wire [8:0] i_data_d10;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C29;
 assign data_C29= i_data_C29;
 wire [8:0] data_d10;
 assign data_d10= i_data_d10;
 wire [8:0] data_d_C29d10;
Mul0000000003  u_000000004B_Mul0000000003(.i_data_1(data_C29), .i_data_2(data_d10), .o_data(data_d_C29d10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_000000001A_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C29d10;
AddSubTree0000000003  u_0000000006_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
