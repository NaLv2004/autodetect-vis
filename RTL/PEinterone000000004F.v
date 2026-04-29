 module PEinterone000000004F (
  i_data_D_inv,
  i_data_m4,
  o_data_v15
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m4;
 output wire [8:0] o_data_v15;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m4;
 assign data_m4= i_data_m4;
 wire [8:0] data_d_D_invm4;
Mul0000000002  u_0000000074_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_m4), .o_data(data_d_D_invm4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v15= data_d_D_invm4;
 endmodule
