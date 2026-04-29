 module PEinterone0000000021 (
  i_data_D_inv,
  i_data_d9,
  o_data_v8
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d9;
 output wire [8:0] o_data_v8;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d9;
 assign data_d9= i_data_d9;
 wire [8:0] data_d_D_invd9;
Mul0000000003  u_000000002F_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_d9), .o_data(data_d_D_invd9), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v8= data_d_D_invd9;
 endmodule
