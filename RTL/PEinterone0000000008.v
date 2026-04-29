 module PEinterone0000000008 (
  i_data_sigma2,
  i_data_d4,
  o_data_v_sig2
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_d4;
 output wire [8:0] o_data_v_sig2;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_d4;
 assign data_d4= i_data_d4;
 wire [8:0] data_d_sigma2d4;
Mul0000000003  u_0000000009_Mul0000000003(.i_data_1(data_sigma2), .i_data_2(data_d4), .o_data(data_d_sigma2d4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig2= data_d_sigma2d4;
 endmodule
