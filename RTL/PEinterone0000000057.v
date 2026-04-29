 module PEinterone0000000057 (
  i_data_C51,
  i_data_v_sig27,
  i_data_C52,
  i_data_d20,
  i_data_C53,
  i_data_d21,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C51;
 input wire [8:0] i_data_v_sig27;
 input wire [8:0] i_data_C52;
 input wire [8:0] i_data_d20;
 input wire [8:0] i_data_C53;
 input wire [8:0] i_data_d21;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C51;
 assign data_C51= i_data_C51;
 wire [8:0] data_v_sig27;
 assign data_v_sig27= i_data_v_sig27;
 wire [8:0] data_C52;
 assign data_C52= i_data_C52;
 wire [8:0] data_d20;
 assign data_d20= i_data_d20;
 wire [8:0] data_C53;
 assign data_C53= i_data_C53;
 wire [8:0] data_d21;
 assign data_d21= i_data_d21;
 wire [8:0] data_d_C51v_sig27;
Mul0000000002  u_0000000080_Mul0000000002(.i_data_1(data_C51), .i_data_2(data_v_sig27), .o_data(data_d_C51v_sig27), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C52d20;
Mul0000000002  u_0000000081_Mul0000000002(.i_data_1(data_C52), .i_data_2(data_d20), .o_data(data_d_C52d20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C53d21;
Mul0000000002  u_0000000082_Mul0000000002(.i_data_1(data_C53), .i_data_2(data_d21), .o_data(data_d_C53d21), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_000000002D_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C51v_sig27;
 assign data_tree[26:18] = data_d_C52d20;
 assign data_tree[35:27] = data_d_C53d21;
AddSubTree000000000A  u_0000000001_AddSubTree000000000A(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
