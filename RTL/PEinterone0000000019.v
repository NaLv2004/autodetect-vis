 module PEinterone0000000019 (
  i_data_D_inv,
  i_data_d7,
  o_data_v5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d7;
 output wire [8:0] o_data_v5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d7;
 assign data_d7= i_data_d7;
 wire [8:0] data_d_D_invd7;
Mul0000000003  u_0000000024_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_d7), .o_data(data_d_D_invd7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v5= data_d_D_invd7;
 endmodule
