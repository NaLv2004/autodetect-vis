 module PEinterone000000001C (
  i_data_x2,
  i_data_C16,
  i_data_v5,
  i_data_C17,
  i_data_d7,
  i_data_C18,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x2;
 input wire [8:0] i_data_C16;
 input wire [8:0] i_data_v5;
 input wire [8:0] i_data_C17;
 input wire [8:0] i_data_d7;
 input wire [8:0] i_data_C18;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x2;
 assign data_x2= i_data_x2;
 wire [8:0] data_C16;
 assign data_C16= i_data_C16;
 wire [8:0] data_v5;
 assign data_v5= i_data_v5;
 wire [8:0] data_C17;
 assign data_C17= i_data_C17;
 wire [8:0] data_d7;
 assign data_d7= i_data_d7;
 wire [8:0] data_C18;
 assign data_C18= i_data_C18;
 wire [8:0] data_d_C16v5;
Mul0000000003  u_0000000027_Mul0000000003(.i_data_1(data_C16), .i_data_2(data_v5), .o_data(data_d_C16v5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C17d7;
Mul0000000003  u_0000000028_Mul0000000003(.i_data_1(data_C17), .i_data_2(data_d7), .o_data(data_d_C17d7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C18d7;
Mul0000000003  u_0000000029_Mul0000000003(.i_data_1(data_C18), .i_data_2(data_d7), .o_data(data_d_C18d7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_0000000011_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C16v5;
 assign data_tree[26:18] = data_d_C17d7;
 assign data_tree[35:27] = data_d_C18d7;
AddSubTree0000000004  u_0000000002_AddSubTree0000000004(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
