 module PEinterone0000000045 (
  i_data_C44,
  i_data_v12,
  i_data_v_sig25,
  i_data_C45,
  i_data_v13,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C44;
 input wire [8:0] i_data_v12;
 input wire [8:0] i_data_v_sig25;
 input wire [8:0] i_data_C45;
 input wire [8:0] i_data_v13;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C44;
 assign data_C44= i_data_C44;
 wire [8:0] data_v12;
 assign data_v12= i_data_v12;
 wire [8:0] data_v_sig25;
 assign data_v_sig25= i_data_v_sig25;
 wire [8:0] data_C45;
 assign data_C45= i_data_C45;
 wire [8:0] data_v13;
 assign data_v13= i_data_v13;
 wire [8:0] data_d_C44v12;
Mul0000000002  u_000000006A_Mul0000000002(.i_data_1(data_C44), .i_data_2(data_v12), .o_data(data_d_C44v12), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C44v_sig25;
Mul0000000002  u_000000006B_Mul0000000002(.i_data_1(data_C44), .i_data_2(data_v_sig25), .o_data(data_d_C44v_sig25), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C45v13;
Mul0000000002  u_000000006C_Mul0000000002(.i_data_1(data_C45), .i_data_2(data_v13), .o_data(data_d_C45v13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000025_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C44v12;
 assign data_tree[26:18] = data_d_C44v_sig25;
 assign data_tree[35:27] = data_d_C45v13;
AddSubTree0000000007  u_0000000005_AddSubTree0000000007(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
