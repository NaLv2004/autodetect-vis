 module PEinterone0000000029 (
  i_data_x2,
  i_data_C17,
  i_data_d8,
  i_data_C18,
  i_data_d9,
  i_data_v_sig10,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x2;
 input wire [8:0] i_data_C17;
 input wire [8:0] i_data_d8;
 input wire [8:0] i_data_C18;
 input wire [8:0] i_data_d9;
 input wire [8:0] i_data_v_sig10;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x2;
 assign data_x2= i_data_x2;
 wire [8:0] data_C17;
 assign data_C17= i_data_C17;
 wire [8:0] data_d8;
 assign data_d8= i_data_d8;
 wire [8:0] data_C18;
 assign data_C18= i_data_C18;
 wire [8:0] data_d9;
 assign data_d9= i_data_d9;
 wire [8:0] data_v_sig10;
 assign data_v_sig10= i_data_v_sig10;
 wire [8:0] data_d_C17d8;
Mul0000000003  u_0000000036_Mul0000000003(.i_data_1(data_C17), .i_data_2(data_d8), .o_data(data_d_C17d8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C18d9;
Mul0000000003  u_0000000037_Mul0000000003(.i_data_1(data_C18), .i_data_2(data_d9), .o_data(data_d_C18d9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C18v_sig10;
Mul0000000003  u_0000000038_Mul0000000003(.i_data_1(data_C18), .i_data_2(data_v_sig10), .o_data(data_d_C18v_sig10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_0000000013_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C17d8;
 assign data_tree[26:18] = data_d_C18d9;
 assign data_tree[35:27] = data_d_C18v_sig10;
AddSubTree0000000008  u_0000000001_AddSubTree0000000008(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
