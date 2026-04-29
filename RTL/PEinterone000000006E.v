 module PEinterone000000006E (
  i_data_C66,
  i_data_d25,
  i_data_C67,
  i_data_v_sig38,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C66;
 input wire [8:0] i_data_d25;
 input wire [8:0] i_data_C67;
 input wire [8:0] i_data_v_sig38;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C66;
 assign data_C66= i_data_C66;
 wire [8:0] data_d25;
 assign data_d25= i_data_d25;
 wire [8:0] data_C67;
 assign data_C67= i_data_C67;
 wire [8:0] data_v_sig38;
 assign data_v_sig38= i_data_v_sig38;
 wire [8:0] data_d_C66d25;
Mul0000000002  u_00000000A5_Mul0000000002(.i_data_1(data_C66), .i_data_2(data_d25), .o_data(data_d_C66d25), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C67d25;
Mul0000000002  u_00000000A6_Mul0000000002(.i_data_1(data_C67), .i_data_2(data_d25), .o_data(data_d_C67d25), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C67v_sig38;
Mul0000000002  u_00000000A7_Mul0000000002(.i_data_1(data_C67), .i_data_2(data_v_sig38), .o_data(data_d_C67v_sig38), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_000000003A_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C66d25;
 assign data_tree[26:18] = data_d_C67d25;
 assign data_tree[35:27] = data_d_C67v_sig38;
AddSubTree0000000005  u_000000000B_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
