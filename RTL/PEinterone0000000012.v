 module PEinterone0000000012 (
  i_data_C8,
  i_data_d5,
  i_data_v_sig2,
  i_data_v_sig3,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C8;
 input wire [8:0] i_data_d5;
 input wire [8:0] i_data_v_sig2;
 input wire [8:0] i_data_v_sig3;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C8;
 assign data_C8= i_data_C8;
 wire [8:0] data_d5;
 assign data_d5= i_data_d5;
 wire [8:0] data_v_sig2;
 assign data_v_sig2= i_data_v_sig2;
 wire [8:0] data_v_sig3;
 assign data_v_sig3= i_data_v_sig3;
 wire [8:0] data_d_C8d5;
Mul0000000003  u_0000000015_Mul0000000003(.i_data_1(data_C8), .i_data_2(data_d5), .o_data(data_d_C8d5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C8v_sig2;
Mul0000000003  u_0000000016_Mul0000000003(.i_data_1(data_C8), .i_data_2(data_v_sig2), .o_data(data_d_C8v_sig2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C8v_sig3;
Mul0000000003  u_0000000017_Mul0000000003(.i_data_1(data_C8), .i_data_2(data_v_sig3), .o_data(data_d_C8v_sig3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_0000000008_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C8d5;
 assign data_tree[26:18] = data_d_C8v_sig2;
 assign data_tree[35:27] = data_d_C8v_sig3;
AddSubTree0000000005  u_0000000001_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
