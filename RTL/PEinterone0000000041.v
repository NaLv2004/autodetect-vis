 module PEinterone0000000041 (
  i_data_C38,
  i_data_d15,
  i_data_v_sig19,
  i_data_C39,
  i_data_v11,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C38;
 input wire [8:0] i_data_d15;
 input wire [8:0] i_data_v_sig19;
 input wire [8:0] i_data_C39;
 input wire [8:0] i_data_v11;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C38;
 assign data_C38= i_data_C38;
 wire [8:0] data_d15;
 assign data_d15= i_data_d15;
 wire [8:0] data_v_sig19;
 assign data_v_sig19= i_data_v_sig19;
 wire [8:0] data_C39;
 assign data_C39= i_data_C39;
 wire [8:0] data_v11;
 assign data_v11= i_data_v11;
 wire [8:0] data_d_C38d15;
Mul0000000002  u_000000005E_Mul0000000002(.i_data_1(data_C38), .i_data_2(data_d15), .o_data(data_d_C38d15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C38v_sig19;
Mul0000000002  u_000000005F_Mul0000000002(.i_data_1(data_C38), .i_data_2(data_v_sig19), .o_data(data_d_C38v_sig19), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C39v11;
Mul0000000002  u_0000000060_Mul0000000002(.i_data_1(data_C39), .i_data_2(data_v11), .o_data(data_d_C39v11), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000021_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C38d15;
 assign data_tree[26:18] = data_d_C38v_sig19;
 assign data_tree[35:27] = data_d_C39v11;
AddSubTree0000000005  u_0000000004_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
