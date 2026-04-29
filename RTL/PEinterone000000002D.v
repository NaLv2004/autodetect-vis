 module PEinterone000000002D (
  i_data_C7,
  i_data_v_sig14,
  i_data_v_sig15,
  i_data_C24,
  i_data_m2,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C7;
 input wire [8:0] i_data_v_sig14;
 input wire [8:0] i_data_v_sig15;
 input wire [8:0] i_data_C24;
 input wire [8:0] i_data_m2;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C7;
 assign data_C7= i_data_C7;
 wire [8:0] data_v_sig14;
 assign data_v_sig14= i_data_v_sig14;
 wire [8:0] data_v_sig15;
 assign data_v_sig15= i_data_v_sig15;
 wire [8:0] data_C24;
 assign data_C24= i_data_C24;
 wire [8:0] data_m2;
 assign data_m2= i_data_m2;
 wire [8:0] data_d_C7v_sig14;
Mul0000000003  u_0000000042_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_v_sig14), .o_data(data_d_C7v_sig14), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C7v_sig15;
Mul0000000003  u_0000000043_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_v_sig15), .o_data(data_d_C7v_sig15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C24m2;
Mul0000000003  u_0000000044_Mul0000000003(.i_data_1(data_C24), .i_data_2(data_m2), .o_data(data_d_C24m2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000017_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C7v_sig14;
 assign data_tree[26:18] = data_d_C7v_sig15;
 assign data_tree[35:27] = data_d_C24m2;
AddSubTree0000000007  u_0000000007_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
