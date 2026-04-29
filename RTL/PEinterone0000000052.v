 module PEinterone0000000052 (
  i_data_D_inv,
  i_data_d20,
  o_data_v16
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d20;
 output wire [8:0] o_data_v16;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d20;
 assign data_d20= i_data_d20;
 wire [8:0] data_d_D_invd20;
Mul0000000002  u_0000000077_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_d20), .o_data(data_d_D_invd20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v16= data_d_D_invd20;
 endmodule
