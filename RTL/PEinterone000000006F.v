 module PEinterone000000006F (
  i_data_C6,
  i_data_v19,
  i_data_v_sig39,
  i_data_C68,
  i_data_d25,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C6;
 input wire [8:0] i_data_v19;
 input wire [8:0] i_data_v_sig39;
 input wire [8:0] i_data_C68;
 input wire [8:0] i_data_d25;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C6;
 assign data_C6= i_data_C6;
 wire [8:0] data_v19;
 assign data_v19= i_data_v19;
 wire [8:0] data_v_sig39;
 assign data_v_sig39= i_data_v_sig39;
 wire [8:0] data_C68;
 assign data_C68= i_data_C68;
 wire [8:0] data_d25;
 assign data_d25= i_data_d25;
 wire [8:0] data_d_C6v19;
Mul0000000002  u_00000000A8_Mul0000000002(.i_data_1(data_C6), .i_data_2(data_v19), .o_data(data_d_C6v19), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C6v_sig39;
Mul0000000002  u_00000000A9_Mul0000000002(.i_data_1(data_C6), .i_data_2(data_v_sig39), .o_data(data_d_C6v_sig39), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C68d25;
Mul0000000002  u_00000000AA_Mul0000000002(.i_data_1(data_C68), .i_data_2(data_d25), .o_data(data_d_C68d25), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_000000003B_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C6v19;
 assign data_tree[26:18] = data_d_C6v_sig39;
 assign data_tree[35:27] = data_d_C68d25;
AddSubTree0000000007  u_0000000007_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
