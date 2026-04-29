 module PEinterone000000005A (
  i_data_C56,
  i_data_d20,
  i_data_v_sig32,
  i_data_C57,
  i_data_v15,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C56;
 input wire [8:0] i_data_d20;
 input wire [8:0] i_data_v_sig32;
 input wire [8:0] i_data_C57;
 input wire [8:0] i_data_v15;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C56;
 assign data_C56= i_data_C56;
 wire [8:0] data_d20;
 assign data_d20= i_data_d20;
 wire [8:0] data_v_sig32;
 assign data_v_sig32= i_data_v_sig32;
 wire [8:0] data_C57;
 assign data_C57= i_data_C57;
 wire [8:0] data_v15;
 assign data_v15= i_data_v15;
 wire [8:0] data_d_C56d20;
Mul0000000002  u_0000000089_Mul0000000002(.i_data_1(data_C56), .i_data_2(data_d20), .o_data(data_d_C56d20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C56v_sig32;
Mul0000000002  u_000000008A_Mul0000000002(.i_data_1(data_C56), .i_data_2(data_v_sig32), .o_data(data_d_C56v_sig32), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C57v15;
Mul0000000002  u_000000008B_Mul0000000002(.i_data_1(data_C57), .i_data_2(data_v15), .o_data(data_d_C57v15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_0000000030_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C56d20;
 assign data_tree[26:18] = data_d_C56v_sig32;
 assign data_tree[35:27] = data_d_C57v15;
AddSubTree0000000009  u_0000000002_AddSubTree0000000009(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
