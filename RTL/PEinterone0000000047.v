 module PEinterone0000000047 (
  i_data_x4,
  i_data_x3,
  o_data_m4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x4;
 input wire [8:0] i_data_x3;
 output wire [8:0] o_data_m4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x4;
 assign data_x4= i_data_x4;
 wire [8:0] data_x3;
 assign data_x3= i_data_x3;
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000027_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000028_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_x3;
AddSubTree0000000003  u_000000000A_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_m4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
