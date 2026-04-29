 module PEinterone000000005C (
  i_data_C60,
  i_data_v17,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C60;
 input wire [8:0] i_data_v17;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C60;
 assign data_C60= i_data_C60;
 wire [8:0] data_v17;
 assign data_v17= i_data_v17;
 wire [8:0] data_d_C60v17;
Mul0000000002  u_000000008F_Mul0000000002(.i_data_1(data_C60), .i_data_2(data_v17), .o_data(data_d_C60v17), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_0000000032_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C60v17;
AddSubTree0000000003  u_000000000C_AddSubTree0000000003(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
