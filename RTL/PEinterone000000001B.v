 module PEinterone000000001B (
  i_data_D_inv,
  i_data_v6,
  o_data_v7
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_v6;
 output wire [8:0] o_data_v7;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_v6;
 assign data_v6= i_data_v6;
 wire [8:0] data_d_D_invv6;
Mul0000000003  u_0000000026_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_v6), .o_data(data_d_D_invv6), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v7= data_d_D_invv6;
 endmodule
