 module PEinterone0000000034 (
  i_data_D_inv,
  i_data_d13,
  o_data_v10
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d13;
 output wire [8:0] o_data_v10;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d13;
 assign data_d13= i_data_d13;
 wire [8:0] data_d_D_invd13;
Mul0000000002  u_000000004D_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_d13), .o_data(data_d_D_invd13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v10= data_d_D_invd13;
 endmodule
