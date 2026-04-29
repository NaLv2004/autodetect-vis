 module PEinterone000000001F (
  i_data_x3,
  i_data_x2,
  o_data_m3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x3;
 input wire [8:0] i_data_x2;
 output wire [8:0] o_data_m3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x3;
 assign data_x3= i_data_x3;
 wire [8:0] data_x2;
 assign data_x2= i_data_x2;
 wire [8:0] data_d_x2;
FxMatch0000000006  u_0000000014_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000015_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_x2;
AddSubTree0000000003  u_0000000005_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_m3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
