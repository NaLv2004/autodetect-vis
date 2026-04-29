 module PEinterone0000000013 (
  i_data_C8,
  i_data_v_sig4,
  i_data_C9,
  i_data_d4,
  i_data_v_sig5,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C8;
 input wire [8:0] i_data_v_sig4;
 input wire [8:0] i_data_C9;
 input wire [8:0] i_data_d4;
 input wire [8:0] i_data_v_sig5;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C8;
 assign data_C8= i_data_C8;
 wire [8:0] data_v_sig4;
 assign data_v_sig4= i_data_v_sig4;
 wire [8:0] data_C9;
 assign data_C9= i_data_C9;
 wire [8:0] data_d4;
 assign data_d4= i_data_d4;
 wire [8:0] data_v_sig5;
 assign data_v_sig5= i_data_v_sig5;
 wire [8:0] data_d_C8v_sig4;
Mul0000000003  u_0000000018_Mul0000000003(.i_data_1(data_C8), .i_data_2(data_v_sig4), .o_data(data_d_C8v_sig4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C9d4;
Mul0000000003  u_0000000019_Mul0000000003(.i_data_1(data_C9), .i_data_2(data_d4), .o_data(data_d_C9d4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C9v_sig5;
Mul0000000003  u_000000001A_Mul0000000003(.i_data_1(data_C9), .i_data_2(data_v_sig5), .o_data(data_d_C9v_sig5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_0000000009_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C8v_sig4;
 assign data_tree[26:18] = data_d_C9d4;
 assign data_tree[35:27] = data_d_C9v_sig5;
AddSubTree0000000006  u_0000000001_AddSubTree0000000006(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
