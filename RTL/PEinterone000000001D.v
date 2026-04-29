 module PEinterone000000001D (
  i_data_C19,
  i_data_m2,
  i_data_C20,
  i_data_v6,
  i_data_C7,
  o_data_x3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C19;
 input wire [8:0] i_data_m2;
 input wire [8:0] i_data_C20;
 input wire [8:0] i_data_v6;
 input wire [8:0] i_data_C7;
 output wire [8:0] o_data_x3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C19;
 assign data_C19= i_data_C19;
 wire [8:0] data_m2;
 assign data_m2= i_data_m2;
 wire [8:0] data_C20;
 assign data_C20= i_data_C20;
 wire [8:0] data_v6;
 assign data_v6= i_data_v6;
 wire [8:0] data_C7;
 assign data_C7= i_data_C7;
 wire [8:0] data_d_C19m2;
Mul0000000003  u_000000002A_Mul0000000003(.i_data_1(data_C19), .i_data_2(data_m2), .o_data(data_d_C19m2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C20v6;
Mul0000000003  u_000000002B_Mul0000000003(.i_data_1(data_C20), .i_data_2(data_v6), .o_data(data_d_C20v6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C7v6;
Mul0000000003  u_000000002C_Mul0000000003(.i_data_1(data_C7), .i_data_2(data_v6), .o_data(data_d_C7v6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000012_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C19m2;
 assign data_tree[26:18] = data_d_C20v6;
 assign data_tree[35:27] = data_d_C7v6;
AddSubTree0000000008  u_0000000002_AddSubTree0000000008(.i_data(data_tree), .o_data(o_data_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
