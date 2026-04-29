 module PEinterone0000000016 (
  i_data_C13,
  i_data_v_sig8,
  i_data_C14,
  i_data_v4,
  i_data_C15,
  o_data_x2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C13;
 input wire [8:0] i_data_v_sig8;
 input wire [8:0] i_data_C14;
 input wire [8:0] i_data_v4;
 input wire [8:0] i_data_C15;
 output wire [8:0] o_data_x2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C13;
 assign data_C13= i_data_C13;
 wire [8:0] data_v_sig8;
 assign data_v_sig8= i_data_v_sig8;
 wire [8:0] data_C14;
 assign data_C14= i_data_C14;
 wire [8:0] data_v4;
 assign data_v4= i_data_v4;
 wire [8:0] data_C15;
 assign data_C15= i_data_C15;
 wire [8:0] data_d_C13v_sig8;
Mul0000000003  u_0000000021_Mul0000000003(.i_data_1(data_C13), .i_data_2(data_v_sig8), .o_data(data_d_C13v_sig8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C14v4;
Mul0000000003  u_0000000022_Mul0000000003(.i_data_1(data_C14), .i_data_2(data_v4), .o_data(data_d_C14v4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C15v4;
Mul0000000003  u_0000000023_Mul0000000003(.i_data_1(data_C15), .i_data_2(data_v4), .o_data(data_d_C15v4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x2;
FxMatch0000000006  u_000000000C_FxMatch0000000006(.i_data(data_x2), .o_data(data_d_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x2;
 assign data_tree[17:9] = data_d_C13v_sig8;
 assign data_tree[26:18] = data_d_C14v4;
 assign data_tree[35:27] = data_d_C15v4;
AddSubTree0000000008  u_0000000001_AddSubTree0000000008(.i_data(data_tree), .o_data(o_data_x2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
