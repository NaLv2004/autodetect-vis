 module PEinterone0000000035 (
  i_data_sigma2,
  i_data_m3,
  o_data_v_sig19
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_m3;
 output wire [8:0] o_data_v_sig19;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_m3;
 assign data_m3= i_data_m3;
 wire [8:0] data_d_sigma2m3;
Mul0000000002  u_000000004E_Mul0000000002(.i_data_1(data_sigma2), .i_data_2(data_m3), .o_data(data_d_sigma2m3), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig19= data_d_sigma2m3;
 endmodule
