 module PEinterone0000000055 (
  i_data_x4,
  i_data_C47,
  i_data_v14,
  i_data_C48,
  i_data_d18,
  i_data_C49,
  i_data_d19,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x4;
 input wire [8:0] i_data_C47;
 input wire [8:0] i_data_v14;
 input wire [8:0] i_data_C48;
 input wire [8:0] i_data_d18;
 input wire [8:0] i_data_C49;
 input wire [8:0] i_data_d19;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x4;
 assign data_x4= i_data_x4;
 wire [8:0] data_C47;
 assign data_C47= i_data_C47;
 wire [8:0] data_v14;
 assign data_v14= i_data_v14;
 wire [8:0] data_C48;
 assign data_C48= i_data_C48;
 wire [8:0] data_d18;
 assign data_d18= i_data_d18;
 wire [8:0] data_C49;
 assign data_C49= i_data_C49;
 wire [8:0] data_d19;
 assign data_d19= i_data_d19;
 wire [8:0] data_d_C47v14;
Mul0000000002  u_000000007A_Mul0000000002(.i_data_1(data_C47), .i_data_2(data_v14), .o_data(data_d_C47v14), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C48d18;
Mul0000000002  u_000000007B_Mul0000000002(.i_data_1(data_C48), .i_data_2(data_d18), .o_data(data_d_C48d18), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C49d19;
Mul0000000002  u_000000007C_Mul0000000002(.i_data_1(data_C49), .i_data_2(data_d19), .o_data(data_d_C49d19), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_000000002B_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C47v14;
 assign data_tree[26:18] = data_d_C48d18;
 assign data_tree[35:27] = data_d_C49d19;
AddSubTree0000000001  u_0000000004_AddSubTree0000000001(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
