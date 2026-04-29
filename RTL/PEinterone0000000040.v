 module PEinterone0000000040 (
  i_data_C35,
  i_data_v_sig18,
  i_data_C36,
  i_data_v10,
  i_data_C37,
  i_data_d15,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C35;
 input wire [8:0] i_data_v_sig18;
 input wire [8:0] i_data_C36;
 input wire [8:0] i_data_v10;
 input wire [8:0] i_data_C37;
 input wire [8:0] i_data_d15;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C35;
 assign data_C35= i_data_C35;
 wire [8:0] data_v_sig18;
 assign data_v_sig18= i_data_v_sig18;
 wire [8:0] data_C36;
 assign data_C36= i_data_C36;
 wire [8:0] data_v10;
 assign data_v10= i_data_v10;
 wire [8:0] data_C37;
 assign data_C37= i_data_C37;
 wire [8:0] data_d15;
 assign data_d15= i_data_d15;
 wire [8:0] data_d_C35v_sig18;
Mul0000000002  u_000000005B_Mul0000000002(.i_data_1(data_C35), .i_data_2(data_v_sig18), .o_data(data_d_C35v_sig18), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C36v10;
Mul0000000002  u_000000005C_Mul0000000002(.i_data_1(data_C36), .i_data_2(data_v10), .o_data(data_d_C36v10), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C37d15;
Mul0000000002  u_000000005D_Mul0000000002(.i_data_1(data_C37), .i_data_2(data_d15), .o_data(data_d_C37d15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000020_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C35v_sig18;
 assign data_tree[26:18] = data_d_C36v10;
 assign data_tree[35:27] = data_d_C37d15;
AddSubTree0000000004  u_0000000003_AddSubTree0000000004(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
