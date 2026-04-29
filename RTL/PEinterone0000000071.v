 module PEinterone0000000071 (
  i_data_C70,
  i_data_v_sig41,
  i_data_C71,
  i_data_m5,
  i_data_C72,
  i_data_v21,
  o_data_x6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_C70;
 input wire [8:0] i_data_v_sig41;
 input wire [8:0] i_data_C71;
 input wire [8:0] i_data_m5;
 input wire [8:0] i_data_C72;
 input wire [8:0] i_data_v21;
 output wire [8:0] o_data_x6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_C70;
 assign data_C70= i_data_C70;
 wire [8:0] data_v_sig41;
 assign data_v_sig41= i_data_v_sig41;
 wire [8:0] data_C71;
 assign data_C71= i_data_C71;
 wire [8:0] data_m5;
 assign data_m5= i_data_m5;
 wire [8:0] data_C72;
 assign data_C72= i_data_C72;
 wire [8:0] data_v21;
 assign data_v21= i_data_v21;
 wire [8:0] data_d_C70v_sig41;
Mul0000000002  u_00000000AE_Mul0000000002(.i_data_1(data_C70), .i_data_2(data_v_sig41), .o_data(data_d_C70v_sig41), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C71m5;
Mul0000000002  u_00000000AF_Mul0000000002(.i_data_1(data_C71), .i_data_2(data_m5), .o_data(data_d_C71m5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C72v21;
Mul0000000002  u_00000000B0_Mul0000000002(.i_data_1(data_C72), .i_data_2(data_v21), .o_data(data_d_C72v21), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x6;
FxMatch0000000006  u_000000003D_FxMatch0000000006(.i_data(data_x6), .o_data(data_d_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x6;
 assign data_tree[17:9] = data_d_C70v_sig41;
 assign data_tree[26:18] = data_d_C71m5;
 assign data_tree[35:27] = data_d_C72v21;
AddSubTree0000000009  u_0000000003_AddSubTree0000000009(.i_data(data_tree), .o_data(o_data_x6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
