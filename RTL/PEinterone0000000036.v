 module PEinterone0000000036 (
  i_data_D_inv,
  i_data_m3,
  o_data_v11
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m3;
 output wire [8:0] o_data_v11;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m3;
 assign data_m3= i_data_m3;
 wire [8:0] data_d_D_invm3;
Mul0000000002  u_000000004F_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_m3), .o_data(data_d_D_invm3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v11= data_d_D_invm3;
 endmodule
