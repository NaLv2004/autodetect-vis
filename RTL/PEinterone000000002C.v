 module PEinterone000000002C (
  i_data_C23,
  i_data_v_sig12,
  i_data_C7,
  i_data_d11,
  i_data_v_sig13,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C23;
 input wire [8:0] i_data_v_sig12;
 input wire [8:0] i_data_C7;
 input wire [8:0] i_data_d11;
 input wire [8:0] i_data_v_sig13;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C23;
 assign data_C23= i_data_C23;
 wire [8:0] data_v_sig12;
 assign data_v_sig12= i_data_v_sig12;
 wire [8:0] data_C7;
 assign data_C7= i_data_C7;
 wire [8:0] data_d11;
 assign data_d11= i_data_d11;
 wire [8:0] data_v_sig13;
 assign data_v_sig13= i_data_v_sig13;
 wire [8:0] data_d_C23v_sig12;
Mul0000000003  u_000000003F_Mul0000000003(.i_data_1(data_C23), .i_data_2(data_v_sig12), .o_data(data_d_C23v_sig12), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C7d11;
Mul0000000003  u_0000000040_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_d11), .o_data(data_d_C7d11), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C7v_sig13;
Mul0000000003  u_0000000041_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_v_sig13), .o_data(data_d_C7v_sig13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000016_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C23v_sig12;
 assign data_tree[26:18] = data_d_C7d11;
 assign data_tree[35:27] = data_d_C7v_sig13;
AddSubTree0000000007  u_0000000006_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
