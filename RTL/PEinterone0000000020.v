 module PEinterone0000000020 (
  i_data_y,
  i_data_b8,
  o_data_r3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_y;
 input wire [8:0] i_data_b8;
 output wire [8:0] o_data_r3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_y;
 assign data_y= i_data_y;
 wire [8:0] data_b8;
 assign data_b8= i_data_b8;
 wire [8:0] data_d_b8;
FxMatch0000000006  u_0000000016_FxMatch0000000006(.i_data(data_b8), .o_data(data_d_b8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_y;
FxMatch0000000006  u_0000000017_FxMatch0000000006(.i_data(data_y), .o_data(data_d_y), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_y;
 assign data_tree[17:9] = data_d_b8;
AddSubTree0000000003  u_0000000006_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_r3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
