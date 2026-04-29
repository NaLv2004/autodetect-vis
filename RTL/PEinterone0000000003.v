 module PEinterone0000000003 (
  i_data_x0,
  i_data_C1,
  i_data_d2,
  i_data_v_sig1,
  i_data_C2,
  i_data_d1,
  o_data_x1
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x0;
 input wire [8:0] i_data_C1;
 input wire [8:0] i_data_d2;
 input wire [8:0] i_data_v_sig1;
 input wire [8:0] i_data_C2;
 input wire [8:0] i_data_d1;
 output wire [8:0] o_data_x1;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x0;
 assign data_x0= i_data_x0;
 wire [8:0] data_C1;
 assign data_C1= i_data_C1;
 wire [8:0] data_d2;
 assign data_d2= i_data_d2;
 wire [8:0] data_v_sig1;
 assign data_v_sig1= i_data_v_sig1;
 wire [8:0] data_C2;
 assign data_C2= i_data_C2;
 wire [8:0] data_d1;
 assign data_d1= i_data_d1;
 wire [8:0] data_d_C1d2;
Mul0000000003  u_0000000003_Mul0000000003(.i_data_1(data_C1), .i_data_2(data_d2), .o_data(data_d_C1d2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C1v_sig1;
Mul0000000003  u_0000000004_Mul0000000003(.i_data_1(data_C1), .i_data_2(data_v_sig1), .o_data(data_d_C1v_sig1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C2d1;
Mul0000000003  u_0000000005_Mul0000000003(.i_data_1(data_C2), .i_data_2(data_d1), .o_data(data_d_C2d1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x0;
FxMatch0000000006  u_0000000001_FxMatch0000000006(.i_data(data_x0), .o_data(data_d_x0), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x0;
 assign data_tree[17:9] = data_d_C1d2;
 assign data_tree[26:18] = data_d_C1v_sig1;
 assign data_tree[35:27] = data_d_C2d1;
AddSubTree0000000001  u_0000000001_AddSubTree0000000001(.i_data(data_tree), .o_data(o_data_x1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
