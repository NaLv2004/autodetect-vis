 module PEinterone0000000017 (
  i_data_x2,
  i_data_x1,
  o_data_m2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x2;
 input wire [8:0] i_data_x1;
 output wire [8:0] o_data_m2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x2;
 assign data_x2= i_data_x2;
 wire [8:0] data_x1;
 assign data_x1= i_data_x1;
 wire [8:0] data_d_x1;
FxMatch0000000006  u_000000000D_FxMatch0000000006(.i_data(data_x1), .o_data(data_d_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_000000000E_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_x1;
AddSubTree0000000003  u_0000000003_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_m2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
