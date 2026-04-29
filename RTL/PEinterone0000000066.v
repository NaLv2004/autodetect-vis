 module PEinterone0000000066 (
  i_data_D_inv,
  i_data_m5,
  o_data_v20
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m5;
 output wire [8:0] o_data_v20;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m5;
 assign data_m5= i_data_m5;
 wire [8:0] data_d_D_invm5;
Mul0000000002  u_0000000097_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_m5), .o_data(data_d_D_invm5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v20= data_d_D_invm5;
 endmodule
