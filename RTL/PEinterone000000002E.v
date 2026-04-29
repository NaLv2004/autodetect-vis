 module PEinterone000000002E (
  i_data_C25,
  i_data_v9,
  i_data_C26,
  i_data_d10,
  i_data_v_sig16,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C25;
 input wire [8:0] i_data_v9;
 input wire [8:0] i_data_C26;
 input wire [8:0] i_data_d10;
 input wire [8:0] i_data_v_sig16;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C25;
 assign data_C25= i_data_C25;
 wire [8:0] data_v9;
 assign data_v9= i_data_v9;
 wire [8:0] data_C26;
 assign data_C26= i_data_C26;
 wire [8:0] data_d10;
 assign data_d10= i_data_d10;
 wire [8:0] data_v_sig16;
 assign data_v_sig16= i_data_v_sig16;
 wire [8:0] data_d_C25v9;
Mul0000000003  u_0000000045_Mul0000000003(.i_data_1(data_C25), .i_data_2(data_v9), .o_data(data_d_C25v9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C26d10;
Mul0000000003  u_0000000046_Mul0000000003(.i_data_1(data_C26), .i_data_2(data_d10), .o_data(data_d_C26d10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C26v_sig16;
Mul0000000003  u_0000000047_Mul0000000003(.i_data_1(data_C26), .i_data_2(data_v_sig16), .o_data(data_d_C26v_sig16), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000018_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C25v9;
 assign data_tree[26:18] = data_d_C26d10;
 assign data_tree[35:27] = data_d_C26v_sig16;
AddSubTree0000000006  u_0000000002_AddSubTree0000000006(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
