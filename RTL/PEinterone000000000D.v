 module PEinterone000000000D (
  i_data_D_inv,
  i_data_d4,
  o_data_v3
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d4;
 output wire [8:0] o_data_v3;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d4;
 assign data_d4= i_data_d4;
 wire [8:0] data_d_D_invd4;
Mul0000000003  u_000000000E_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_d4), .o_data(data_d_D_invd4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v3= data_d_D_invd4;
 endmodule
