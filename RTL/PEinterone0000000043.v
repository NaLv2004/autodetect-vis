 module PEinterone0000000043 (
  i_data_C41,
  i_data_v_sig21,
  i_data_v_sig22,
  i_data_C42,
  i_data_d17,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C41;
 input wire [8:0] i_data_v_sig21;
 input wire [8:0] i_data_v_sig22;
 input wire [8:0] i_data_C42;
 input wire [8:0] i_data_d17;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C41;
 assign data_C41= i_data_C41;
 wire [8:0] data_v_sig21;
 assign data_v_sig21= i_data_v_sig21;
 wire [8:0] data_v_sig22;
 assign data_v_sig22= i_data_v_sig22;
 wire [8:0] data_C42;
 assign data_C42= i_data_C42;
 wire [8:0] data_d17;
 assign data_d17= i_data_d17;
 wire [8:0] data_d_C41v_sig21;
Mul0000000002  u_0000000064_Mul0000000002(.i_data_1(data_C41), .i_data_2(data_v_sig21), .o_data(data_d_C41v_sig21), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C41v_sig22;
Mul0000000002  u_0000000065_Mul0000000002(.i_data_1(data_C41), .i_data_2(data_v_sig22), .o_data(data_d_C41v_sig22), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C42d17;
Mul0000000002  u_0000000066_Mul0000000002(.i_data_1(data_C42), .i_data_2(data_d17), .o_data(data_d_C42d17), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x4;
FxMatch0000000006  u_0000000023_FxMatch0000000006(.i_data(data_x4), .o_data(data_d_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x4;
 assign data_tree[17:9] = data_d_C41v_sig21;
 assign data_tree[26:18] = data_d_C41v_sig22;
 assign data_tree[35:27] = data_d_C42d17;
AddSubTree0000000005  u_0000000006_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
