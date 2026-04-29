 module PEinterone000000005D (
  i_data_x5,
  i_data_x4,
  o_data_m5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x5;
 input wire [8:0] i_data_x4;
 output wire [8:0] o_data_m5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x5;
 assign data_x5= i_data_x5;
 wire [8:0] data_x4;
 assign data_x4= i_data_x4;
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000033_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_0000000034_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_x4;
AddSubTree0000000003  u_000000000D_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_m5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
