 module PEinterone0000000070 (
  i_data_C68,
  i_data_v_sig40,
  i_data_C69,
  i_data_v20,
  i_data_C70,
  i_data_d27,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C68;
 input wire [8:0] i_data_v_sig40;
 input wire [8:0] i_data_C69;
 input wire [8:0] i_data_v20;
 input wire [8:0] i_data_C70;
 input wire [8:0] i_data_d27;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C68;
 assign data_C68= i_data_C68;
 wire [8:0] data_v_sig40;
 assign data_v_sig40= i_data_v_sig40;
 wire [8:0] data_C69;
 assign data_C69= i_data_C69;
 wire [8:0] data_v20;
 assign data_v20= i_data_v20;
 wire [8:0] data_C70;
 assign data_C70= i_data_C70;
 wire [8:0] data_d27;
 assign data_d27= i_data_d27;
 wire [8:0] data_d_C68v_sig40;
Mul0000000002  u_00000000AB_Mul0000000002(.i_data_1(data_C68), .i_data_2(data_v_sig40), .o_data(data_d_C68v_sig40), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C69v20;
Mul0000000002  u_00000000AC_Mul0000000002(.i_data_1(data_C69), .i_data_2(data_v20), .o_data(data_d_C69v20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C70d27;
Mul0000000002  u_00000000AD_Mul0000000002(.i_data_1(data_C70), .i_data_2(data_d27), .o_data(data_d_C70d27), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_000000003C_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C68v_sig40;
 assign data_tree[26:18] = data_d_C69v20;
 assign data_tree[35:27] = data_d_C70d27;
AddSubTree0000000007  u_0000000008_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
