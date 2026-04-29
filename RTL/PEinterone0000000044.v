 module PEinterone0000000044 (
  i_data_C42,
  i_data_v_sig23,
  i_data_C43,
  i_data_d15,
  i_data_v_sig24,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C42;
 input wire [8:0] i_data_v_sig23;
 input wire [8:0] i_data_C43;
 input wire [8:0] i_data_d15;
 input wire [8:0] i_data_v_sig24;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C42;
 assign data_C42= i_data_C42;
 wire [8:0] data_v_sig23;
 assign data_v_sig23= i_data_v_sig23;
 wire [8:0] data_C43;
 assign data_C43= i_data_C43;
 wire [8:0] data_d15;
 assign data_d15= i_data_d15;
 wire [8:0] data_v_sig24;
 assign data_v_sig24= i_data_v_sig24;
 wire [8:0] data_d_C42v_sig23;
Mul0000000002  u_0000000067_Mul0000000002(.i_data_1(data_C42), .i_data_2(data_v_sig23), .o_data(data_d_C42v_sig23), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C43d15;
Mul0000000002  u_0000000068_Mul0000000002(.i_data_1(data_C43), .i_data_2(data_d15), .o_data(data_d_C43d15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C43v_sig24;
Mul0000000002  u_0000000069_Mul0000000002(.i_data_1(data_C43), .i_data_2(data_v_sig24), .o_data(data_d_C43v_sig24), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000024_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C42v_sig23;
 assign data_tree[26:18] = data_d_C43d15;
 assign data_tree[35:27] = data_d_C43v_sig24;
AddSubTree0000000005  u_0000000007_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
