 module PEinterone0000000025 (
  i_data_x3,
  i_data_C23,
  i_data_v8,
  i_data_C24,
  i_data_d9,
  i_data_C25,
  o_data_x4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_x3;
 input wire [8:0] i_data_C23;
 input wire [8:0] i_data_v8;
 input wire [8:0] i_data_C24;
 input wire [8:0] i_data_d9;
 input wire [8:0] i_data_C25;
 output wire [8:0] o_data_x4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_x3;
 assign data_x3= i_data_x3;
 wire [8:0] data_C23;
 assign data_C23= i_data_C23;
 wire [8:0] data_v8;
 assign data_v8= i_data_v8;
 wire [8:0] data_C24;
 assign data_C24= i_data_C24;
 wire [8:0] data_d9;
 assign data_d9= i_data_d9;
 wire [8:0] data_C25;
 assign data_C25= i_data_C25;
 wire [8:0] data_d_C23v8;
Mul0000000003  u_0000000033_Mul0000000003(.i_data_1(data_C23), .i_data_2(data_v8), .o_data(data_d_C23v8), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C24d9;
Mul0000000003  u_0000000034_Mul0000000003(.i_data_1(data_C24), .i_data_2(data_d9), .o_data(data_d_C24d9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_C25d9;
Mul0000000003  u_0000000035_Mul0000000003(.i_data_1(data_C25), .i_data_2(data_d9), .o_data(data_d_C25d9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [8:0] data_d_x3;
FxMatch0000000006  u_0000000018_FxMatch0000000006(.i_data(data_x3), .o_data(data_d_x3), .i_clk(i_clk), .i_rst_n(i_rst_n));
  wire [35:0] data_tree;
 assign data_tree[8:0] = data_d_x3;
 assign data_tree[17:9] = data_d_C23v8;
 assign data_tree[26:18] = data_d_C24d9;
 assign data_tree[35:27] = data_d_C25d9;
AddSubTree000000000A  u_0000000001_AddSubTree000000000A(.i_data(data_tree), .o_data(o_data_x4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
