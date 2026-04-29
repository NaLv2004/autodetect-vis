 module PEinterone0000000063 (
  i_data_sigma2,
  i_data_m5,
  o_data_v_sig37
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_m5;
 output wire [8:0] o_data_v_sig37;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_m5;
 assign data_m5= i_data_m5;
 wire [8:0] data_d_sigma2m5;
Mul0000000002  u_0000000094_Mul0000000002(.i_data_1(data_sigma2), .i_data_2(data_m5), .o_data(data_d_sigma2m5), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig37= data_d_sigma2m5;
 endmodule
