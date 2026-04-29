 module PEinterone000000006D (
  i_data_C65,
  i_data_v_sig35,
  i_data_v_sig36,
  i_data_v_sig37,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C65;
 input wire [8:0] i_data_v_sig35;
 input wire [8:0] i_data_v_sig36;
 input wire [8:0] i_data_v_sig37;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C65;
 assign data_C65= i_data_C65;
 wire [8:0] data_v_sig35;
 assign data_v_sig35= i_data_v_sig35;
 wire [8:0] data_v_sig36;
 assign data_v_sig36= i_data_v_sig36;
 wire [8:0] data_v_sig37;
 assign data_v_sig37= i_data_v_sig37;
 wire [8:0] data_d_C65v_sig35;
Mul0000000002  u_00000000A2_Mul0000000002(.i_data_1(data_C65), .i_data_2(data_v_sig35), .o_data(data_d_C65v_sig35), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C65v_sig36;
Mul0000000002  u_00000000A3_Mul0000000002(.i_data_1(data_C65), .i_data_2(data_v_sig36), .o_data(data_d_C65v_sig36), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C65v_sig37;
Mul0000000002  u_00000000A4_Mul0000000002(.i_data_1(data_C65), .i_data_2(data_v_sig37), .o_data(data_d_C65v_sig37), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_0000000039_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C65v_sig35;
 assign data_tree[26:18] = data_d_C65v_sig36;
 assign data_tree[35:27] = data_d_C65v_sig37;
AddSubTree0000000005  u_000000000A_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
