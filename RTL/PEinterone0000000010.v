 module PEinterone0000000010 (
  i_data_sigma2,
  i_data_v4,
  o_data_v_sig8
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_v4;
 output wire [8:0] o_data_v_sig8;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_v4;
 assign data_v4= i_data_v4;
 wire [8:0] data_d_sigma2v4;
Mul0000000003  u_0000000011_Mul0000000003(.i_data_1(data_sigma2), .i_data_2(data_v4), .o_data(data_d_sigma2v4), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig8= data_d_sigma2v4;
 endmodule
