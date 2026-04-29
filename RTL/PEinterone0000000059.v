 module PEinterone0000000059 (
  i_data_C54,
  i_data_m4,
  i_data_C55,
  i_data_d22,
  i_data_v_sig31,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C54;
 input wire [8:0] i_data_m4;
 input wire [8:0] i_data_C55;
 input wire [8:0] i_data_d22;
 input wire [8:0] i_data_v_sig31;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C54;
 assign data_C54= i_data_C54;
 wire [8:0] data_m4;
 assign data_m4= i_data_m4;
 wire [8:0] data_C55;
 assign data_C55= i_data_C55;
 wire [8:0] data_d22;
 assign data_d22= i_data_d22;
 wire [8:0] data_v_sig31;
 assign data_v_sig31= i_data_v_sig31;
 wire [8:0] data_d_C54m4;
Mul0000000002  u_0000000086_Mul0000000002(.i_data_1(data_C54), .i_data_2(data_m4), .o_data(data_d_C54m4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C55d22;
Mul0000000002  u_0000000087_Mul0000000002(.i_data_1(data_C55), .i_data_2(data_d22), .o_data(data_d_C55d22), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C55v_sig31;
Mul0000000002  u_0000000088_Mul0000000002(.i_data_1(data_C55), .i_data_2(data_v_sig31), .o_data(data_d_C55v_sig31), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_000000002F_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C54m4;
 assign data_tree[26:18] = data_d_C55d22;
 assign data_tree[35:27] = data_d_C55v_sig31;
AddSubTree0000000008  u_0000000003_AddSubTree0000000008(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
