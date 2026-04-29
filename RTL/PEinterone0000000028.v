 module PEinterone0000000028 (
  i_data_sigma2,
  i_data_v7,
  o_data_v_sig17
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_v7;
 output wire [8:0] o_data_v_sig17;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_v7;
 assign data_v7= i_data_v7;
 wire [8:0] data_d_sigma2v7;
Mul0000000003  u_0000000035_Mul0000000003(.i_data_1(data_sigma2), .i_data_2(data_v7), .o_data(data_d_sigma2v7), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig17= data_d_sigma2v7;
 endmodule
