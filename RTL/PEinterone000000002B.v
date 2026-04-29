 module PEinterone000000002B (
  i_data_C22,
  i_data_v8,
  i_data_v_sig11,
  i_data_C23,
  i_data_d10,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C22;
 input wire [8:0] i_data_v8;
 input wire [8:0] i_data_v_sig11;
 input wire [8:0] i_data_C23;
 input wire [8:0] i_data_d10;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C22;
 assign data_C22= i_data_C22;
 wire [8:0] data_v8;
 assign data_v8= i_data_v8;
 wire [8:0] data_v_sig11;
 assign data_v_sig11= i_data_v_sig11;
 wire [8:0] data_C23;
 assign data_C23= i_data_C23;
 wire [8:0] data_d10;
 assign data_d10= i_data_d10;
 wire [8:0] data_d_C22v8;
Mul0000000003  u_000000003C_Mul0000000003(.i_data_1(data_C22), .i_data_2(data_v8), .o_data(data_d_C22v8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C22v_sig11;
Mul0000000003  u_000000003D_Mul0000000003(.i_data_1(data_C22), .i_data_2(data_v_sig11), .o_data(data_d_C22v_sig11), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C23d10;
Mul0000000003  u_000000003E_Mul0000000003(.i_data_1(data_C23), .i_data_2(data_d10), .o_data(data_d_C23d10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000015_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C22v8;
 assign data_tree[26:18] = data_d_C22v_sig11;
 assign data_tree[35:27] = data_d_C23d10;
AddSubTree0000000007  u_0000000005_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
