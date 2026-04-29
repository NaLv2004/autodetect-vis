 module PEinterone0000000014 (
  i_data_C10,
  i_data_d4,
  i_data_v_sig6,
  i_data_C11,
  i_data_m1,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C10;
 input wire [8:0] i_data_d4;
 input wire [8:0] i_data_v_sig6;
 input wire [8:0] i_data_C11;
 input wire [8:0] i_data_m1;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C10;
 assign data_C10= i_data_C10;
 wire [8:0] data_d4;
 assign data_d4= i_data_d4;
 wire [8:0] data_v_sig6;
 assign data_v_sig6= i_data_v_sig6;
 wire [8:0] data_C11;
 assign data_C11= i_data_C11;
 wire [8:0] data_m1;
 assign data_m1= i_data_m1;
 wire [8:0] data_d_C10d4;
Mul0000000003  u_000000001B_Mul0000000003(.i_data_1(data_C10), .i_data_2(data_d4), .o_data(data_d_C10d4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C10v_sig6;
Mul0000000003  u_000000001C_Mul0000000003(.i_data_1(data_C10), .i_data_2(data_v_sig6), .o_data(data_d_C10v_sig6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C11m1;
Mul0000000003  u_000000001D_Mul0000000003(.i_data_1(data_C11), .i_data_2(data_m1), .o_data(data_d_C11m1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_000000000A_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C10d4;
 assign data_tree[26:18] = data_d_C10v_sig6;
 assign data_tree[35:27] = data_d_C11m1;
AddSubTree0000000001  u_0000000002_AddSubTree0000000001(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
