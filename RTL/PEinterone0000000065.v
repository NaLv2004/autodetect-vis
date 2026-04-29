 module PEinterone0000000065 (
  i_data_D_inv,
  i_data_d25,
  o_data_v19
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d25;
 output wire [8:0] o_data_v19;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d25;
 assign data_d25= i_data_d25;
 wire [8:0] data_d_D_invd25;
Mul0000000002  u_0000000096_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_d25), .o_data(data_d_D_invd25), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v19= data_d_D_invd25;
 endmodule
