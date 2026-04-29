 module PEinterone0000000056 (
  i_data_C49,
  i_data_v_sig26,
  i_data_C50,
  i_data_d18,
  i_data_C51,
  i_data_d20,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C49;
 input wire [8:0] i_data_v_sig26;
 input wire [8:0] i_data_C50;
 input wire [8:0] i_data_d18;
 input wire [8:0] i_data_C51;
 input wire [8:0] i_data_d20;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C49;
 assign data_C49= i_data_C49;
 wire [8:0] data_v_sig26;
 assign data_v_sig26= i_data_v_sig26;
 wire [8:0] data_C50;
 assign data_C50= i_data_C50;
 wire [8:0] data_d18;
 assign data_d18= i_data_d18;
 wire [8:0] data_C51;
 assign data_C51= i_data_C51;
 wire [8:0] data_d20;
 assign data_d20= i_data_d20;
 wire [8:0] data_d_C49v_sig26;
Mul0000000002  u_000000007D_Mul0000000002(.i_data_1(data_C49), .i_data_2(data_v_sig26), .o_data(data_d_C49v_sig26), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C50d18;
Mul0000000002  u_000000007E_Mul0000000002(.i_data_1(data_C50), .i_data_2(data_d18), .o_data(data_d_C50d18), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C51d20;
Mul0000000002  u_000000007F_Mul0000000002(.i_data_1(data_C51), .i_data_2(data_d20), .o_data(data_d_C51d20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_000000002C_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C49v_sig26;
 assign data_tree[26:18] = data_d_C50d18;
 assign data_tree[35:27] = data_d_C51d20;
AddSubTree0000000004  u_0000000004_AddSubTree0000000004(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
