 module PEinterone0000000072 (
  i_data_C73,
  i_data_v20,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C73;
 input wire [8:0] i_data_v20;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C73;
 assign data_C73= i_data_C73;
 wire [8:0] data_v20;
 assign data_v20= i_data_v20;
 wire [8:0] data_d_C73v20;
Mul0000000002  u_00000000B1_Mul0000000002(.i_data_1(data_C73), .i_data_2(data_v20), .o_data(data_d_C73v20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_000000003E_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [17:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C73v20;
AddSubTree000000000B  u_0000000001_AddSubTree000000000B(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
