 module PEinterone0000000007 (
  i_data_D_inv,
  i_data_d3,
  o_data_v2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d3;
 output wire [8:0] o_data_v2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d3;
 assign data_d3= i_data_d3;
 wire [8:0] data_d_D_invd3;
Mul0000000003  u_0000000008_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_d3), .o_data(data_d_D_invd3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v2= data_d_D_invd3;
 endmodule
