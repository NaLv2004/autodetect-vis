 module PEinterone000000003F (
  i_data_x3,
  i_data_C33,
  i_data_d13,
  i_data_C34,
  i_data_C35,
  i_data_d14,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x3;
 input wire [8:0] i_data_C33;
 input wire [8:0] i_data_d13;
 input wire [8:0] i_data_C34;
 input wire [8:0] i_data_C35;
 input wire [8:0] i_data_d14;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x3;
 assign data_x3= i_data_x3;
 wire [8:0] data_C33;
 assign data_C33= i_data_C33;
 wire [8:0] data_d13;
 assign data_d13= i_data_d13;
 wire [8:0] data_C34;
 assign data_C34= i_data_C34;
 wire [8:0] data_C35;
 assign data_C35= i_data_C35;
 wire [8:0] data_d14;
 assign data_d14= i_data_d14;
 wire [8:0] data_d_C33d13;
Mul0000000002  u_0000000058_Mul0000000002(.i_data_1(data_C33), .i_data_2(data_d13), .o_data(data_d_C33d13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C34d13;
Mul0000000002  u_0000000059_Mul0000000002(.i_data_1(data_C34), .i_data_2(data_d13), .o_data(data_d_C34d13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C35d14;
Mul0000000002  u_000000005A_Mul0000000002(.i_data_1(data_C35), .i_data_2(data_d14), .o_data(data_d_C35d14), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_000000001F_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C33d13;
 assign data_tree[26:18] = data_d_C34d13;
 assign data_tree[35:27] = data_d_C35d14;
AddSubTree0000000005  u_0000000003_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
