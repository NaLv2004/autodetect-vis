 module PEinterone000000003C (
  i_data_D_inv,
  i_data_d15,
  o_data_v12
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d15;
 output wire [8:0] o_data_v12;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d15;
 assign data_d15= i_data_d15;
 wire [8:0] data_d_D_invd15;
Mul0000000002  u_0000000055_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_d15), .o_data(data_d_D_invd15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v12= data_d_D_invd15;
 endmodule
