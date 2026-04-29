 module PEinterone0000000005 (
  i_data_x1,
  i_data_x0,
  o_data_m1
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x1;
 input wire [8:0] i_data_x0;
 output wire [8:0] o_data_m1;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x1;
 assign data_x1= i_data_x1;
 wire [8:0] data_x0;
 assign data_x0= i_data_x0;
 wire [8:0] data_d_x1;
FxMatch0000000006  u_0000000003_FxMatch0000000006(.i_data(data_x1), .o_data(data_d_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x0;
FxMatch0000000006  u_0000000004_FxMatch0000000006(.i_data(data_x0), .o_data(data_d_x0), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x1;
 assign data_tree[17:9] = data_d_x0;
AddSubTree0000000003  u_0000000001_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_m1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
