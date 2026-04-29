 module PEinterone0000000026 (
  i_data_C26,
  i_data_d10,
  i_data_v_sig9,
  i_data_C27,
  i_data_m3,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C26;
 input wire [8:0] i_data_d10;
 input wire [8:0] i_data_v_sig9;
 input wire [8:0] i_data_C27;
 input wire [8:0] i_data_m3;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C26;
 assign data_C26= i_data_C26;
 wire [8:0] data_d10;
 assign data_d10= i_data_d10;
 wire [8:0] data_v_sig9;
 assign data_v_sig9= i_data_v_sig9;
 wire [8:0] data_C27;
 assign data_C27= i_data_C27;
 wire [8:0] data_m3;
 assign data_m3= i_data_m3;
 wire [8:0] data_d_C26d10;
Mul0000000003  u_0000000036_Mul0000000003(.i_data_1(data_C26), .i_data_2(data_d10), .o_data(data_d_C26d10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C26v_sig9;
Mul0000000003  u_0000000037_Mul0000000003(.i_data_1(data_C26), .i_data_2(data_v_sig9), .o_data(data_d_C26v_sig9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C27m3;
Mul0000000003  u_0000000038_Mul0000000003(.i_data_1(data_C27), .i_data_2(data_m3), .o_data(data_d_C27m3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000019_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C26d10;
 assign data_tree[26:18] = data_d_C26v_sig9;
 assign data_tree[35:27] = data_d_C27m3;
AddSubTree0000000001  u_0000000003_AddSubTree0000000001(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
