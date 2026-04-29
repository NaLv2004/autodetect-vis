 module PEinterone000000006B (
  i_data_x5,
  i_data_C61,
  i_data_d23,
  i_data_C62,
  i_data_v18,
  i_data_C63,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x5;
 input wire [8:0] i_data_C61;
 input wire [8:0] i_data_d23;
 input wire [8:0] i_data_C62;
 input wire [8:0] i_data_v18;
 input wire [8:0] i_data_C63;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x5;
 assign data_x5= i_data_x5;
 wire [8:0] data_C61;
 assign data_C61= i_data_C61;
 wire [8:0] data_d23;
 assign data_d23= i_data_d23;
 wire [8:0] data_C62;
 assign data_C62= i_data_C62;
 wire [8:0] data_v18;
 assign data_v18= i_data_v18;
 wire [8:0] data_C63;
 assign data_C63= i_data_C63;
 wire [8:0] data_d_C61d23;
Mul0000000002  u_000000009C_Mul0000000002(.i_data_1(data_C61), .i_data_2(data_d23), .o_data(data_d_C61d23), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C62v18;
Mul0000000002  u_000000009D_Mul0000000002(.i_data_1(data_C62), .i_data_2(data_v18), .o_data(data_d_C62v18), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C63d23;
Mul0000000002  u_000000009E_Mul0000000002(.i_data_1(data_C63), .i_data_2(data_d23), .o_data(data_d_C63d23), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_0000000037_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C61d23;
 assign data_tree[26:18] = data_d_C62v18;
 assign data_tree[35:27] = data_d_C63d23;
AddSubTree0000000004  u_0000000005_AddSubTree0000000004(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
