 module PEinterone000000006C (
  i_data_C64,
  i_data_d24,
  i_data_v_sig34,
  i_data_C65,
  i_data_d26,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C64;
 input wire [8:0] i_data_d24;
 input wire [8:0] i_data_v_sig34;
 input wire [8:0] i_data_C65;
 input wire [8:0] i_data_d26;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C64;
 assign data_C64= i_data_C64;
 wire [8:0] data_d24;
 assign data_d24= i_data_d24;
 wire [8:0] data_v_sig34;
 assign data_v_sig34= i_data_v_sig34;
 wire [8:0] data_C65;
 assign data_C65= i_data_C65;
 wire [8:0] data_d26;
 assign data_d26= i_data_d26;
 wire [8:0] data_d_C64d24;
Mul0000000002  u_000000009F_Mul0000000002(.i_data_1(data_C64), .i_data_2(data_d24), .o_data(data_d_C64d24), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C64v_sig34;
Mul0000000002  u_00000000A0_Mul0000000002(.i_data_1(data_C64), .i_data_2(data_v_sig34), .o_data(data_d_C64v_sig34), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C65d26;
Mul0000000002  u_00000000A1_Mul0000000002(.i_data_1(data_C65), .i_data_2(data_d26), .o_data(data_d_C65d26), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_0000000038_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C64d24;
 assign data_tree[26:18] = data_d_C64v_sig34;
 assign data_tree[35:27] = data_d_C65d26;
AddSubTree0000000005  u_0000000009_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
