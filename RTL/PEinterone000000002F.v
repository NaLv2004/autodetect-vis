 module PEinterone000000002F (
  i_data_C27,
  i_data_d12,
  i_data_v_sig17,
  i_data_C28,
  i_data_v7,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C27;
 input wire [8:0] i_data_d12;
 input wire [8:0] i_data_v_sig17;
 input wire [8:0] i_data_C28;
 input wire [8:0] i_data_v7;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C27;
 assign data_C27= i_data_C27;
 wire [8:0] data_d12;
 assign data_d12= i_data_d12;
 wire [8:0] data_v_sig17;
 assign data_v_sig17= i_data_v_sig17;
 wire [8:0] data_C28;
 assign data_C28= i_data_C28;
 wire [8:0] data_v7;
 assign data_v7= i_data_v7;
 wire [8:0] data_d_C27d12;
Mul0000000003  u_0000000048_Mul0000000003(.i_data_1(data_C27), .i_data_2(data_d12), .o_data(data_d_C27d12), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C27v_sig17;
Mul0000000003  u_0000000049_Mul0000000003(.i_data_1(data_C27), .i_data_2(data_v_sig17), .o_data(data_d_C27v_sig17), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C28v7;
Mul0000000003  u_000000004A_Mul0000000003(.i_data_1(data_C28), .i_data_2(data_v7), .o_data(data_d_C28v7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000019_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C27d12;
 assign data_tree[26:18] = data_d_C27v_sig17;
 assign data_tree[35:27] = data_d_C28v7;
AddSubTree0000000005  u_0000000002_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
