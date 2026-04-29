 module PEinterone0000000023 (
  i_data_D_inv,
  i_data_m3,
  o_data_v9
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m3;
 output wire [8:0] o_data_v9;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m3;
 assign data_m3= i_data_m3;
 wire [8:0] data_d_D_invm3;
Mul0000000003  u_0000000031_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_m3), .o_data(data_d_D_invm3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v9= data_d_D_invm3;
 endmodule
