 module PEinterone0000000058 (
  i_data_C53,
  i_data_v_sig28,
  i_data_v_sig29,
  i_data_v_sig30,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C53;
 input wire [8:0] i_data_v_sig28;
 input wire [8:0] i_data_v_sig29;
 input wire [8:0] i_data_v_sig30;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C53;
 assign data_C53= i_data_C53;
 wire [8:0] data_v_sig28;
 assign data_v_sig28= i_data_v_sig28;
 wire [8:0] data_v_sig29;
 assign data_v_sig29= i_data_v_sig29;
 wire [8:0] data_v_sig30;
 assign data_v_sig30= i_data_v_sig30;
 wire [8:0] data_d_C53v_sig28;
Mul0000000002  u_0000000083_Mul0000000002(.i_data_1(data_C53), .i_data_2(data_v_sig28), .o_data(data_d_C53v_sig28), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C53v_sig29;
Mul0000000002  u_0000000084_Mul0000000002(.i_data_1(data_C53), .i_data_2(data_v_sig29), .o_data(data_d_C53v_sig29), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C53v_sig30;
Mul0000000002  u_0000000085_Mul0000000002(.i_data_1(data_C53), .i_data_2(data_v_sig30), .o_data(data_d_C53v_sig30), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_000000002E_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C53v_sig28;
 assign data_tree[26:18] = data_d_C53v_sig29;
 assign data_tree[35:27] = data_d_C53v_sig30;
AddSubTree0000000007  u_0000000006_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
