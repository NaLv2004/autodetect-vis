 module PEinterone0000000049 (
  i_data_D_inv,
  i_data_d18,
  o_data_v14
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_d18;
 output wire [8:0] o_data_v14;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_d18;
 assign data_d18= i_data_d18;
 wire [8:0] data_d_D_invd18;
Mul0000000002  u_000000006E_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_d18), .o_data(data_d_D_invd18), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v14= data_d_D_invd18;
 endmodule
