 module PEinterone000000005B (
  i_data_C58,
  i_data_v15,
  i_data_C59,
  i_data_v16,
  i_data_v_sig33,
  o_data_x5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C58;
 input wire [8:0] i_data_v15;
 input wire [8:0] i_data_C59;
 input wire [8:0] i_data_v16;
 input wire [8:0] i_data_v_sig33;
 output wire [8:0] o_data_x5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C58;
 assign data_C58= i_data_C58;
 wire [8:0] data_v15;
 assign data_v15= i_data_v15;
 wire [8:0] data_C59;
 assign data_C59= i_data_C59;
 wire [8:0] data_v16;
 assign data_v16= i_data_v16;
 wire [8:0] data_v_sig33;
 assign data_v_sig33= i_data_v_sig33;
 wire [8:0] data_d_C58v15;
Mul0000000002  u_000000008C_Mul0000000002(.i_data_1(data_C58), .i_data_2(data_v15), .o_data(data_d_C58v15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C59v16;
Mul0000000002  u_000000008D_Mul0000000002(.i_data_1(data_C59), .i_data_2(data_v16), .o_data(data_d_C59v16), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C59v_sig33;
Mul0000000002  u_000000008E_Mul0000000002(.i_data_1(data_C59), .i_data_2(data_v_sig33), .o_data(data_d_C59v_sig33), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x5;
FxMatch0000000006  u_0000000031_FxMatch0000000006(.i_data(data_x5), .o_data(data_d_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x5;
 assign data_tree[17:9] = data_d_C58v15;
 assign data_tree[26:18] = data_d_C59v16;
 assign data_tree[35:27] = data_d_C59v_sig33;
AddSubTree0000000005  u_0000000008_AddSubTree0000000005(.i_data(data_tree), .o_data(o_data_x5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
