 module PEinterone0000000006 (
  i_data_y,
  i_data_b2,
  o_data_r1
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_y;
 input wire [8:0] i_data_b2;
 output wire [8:0] o_data_r1;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_y;
 assign data_y= i_data_y;
 wire [8:0] data_b2;
 assign data_b2= i_data_b2;
 wire [8:0] data_d_b2;
FxMatch0000000006  u_0000000005_FxMatch0000000006(.i_data(data_b2), .o_data(data_d_b2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_y;
FxMatch0000000006  u_0000000006_FxMatch0000000006(.i_data(data_y), .o_data(data_d_y), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_y;
 assign data_tree[17:9] = data_d_b2;
AddSubTree0000000003  u_0000000002_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_r1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
