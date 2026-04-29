 module PEinterone0000000015 (
  i_data_C12,
  i_data_v3,
  i_data_v_sig7,
  i_data_C13,
  i_data_d6,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C12;
 input wire [8:0] i_data_v3;
 input wire [8:0] i_data_v_sig7;
 input wire [8:0] i_data_C13;
 input wire [8:0] i_data_d6;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C12;
 assign data_C12= i_data_C12;
 wire [8:0] data_v3;
 assign data_v3= i_data_v3;
 wire [8:0] data_v_sig7;
 assign data_v_sig7= i_data_v_sig7;
 wire [8:0] data_C13;
 assign data_C13= i_data_C13;
 wire [8:0] data_d6;
 assign data_d6= i_data_d6;
 wire [8:0] data_d_C12v3;
Mul0000000003  u_000000001E_Mul0000000003(.i_data_1(data_C12), .i_data_2(data_v3), .o_data(data_d_C12v3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C12v_sig7;
Mul0000000003  u_000000001F_Mul0000000003(.i_data_1(data_C12), .i_data_2(data_v_sig7), .o_data(data_d_C12v_sig7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C13d6;
Mul0000000003  u_0000000020_Mul0000000003(.i_data_1(data_C13), .i_data_2(data_d6), .o_data(data_d_C13d6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_000000000B_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C12v3;
 assign data_tree[26:18] = data_d_C12v_sig7;
 assign data_tree[35:27] = data_d_C13d6;
AddSubTree0000000007  u_0000000001_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
