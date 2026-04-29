 module PEinterone000000000B (
  i_data_sigma2,
  i_data_m1,
  o_data_v_sig5
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_m1;
 output wire [8:0] o_data_v_sig5;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_m1;
 assign data_m1= i_data_m1;
 wire [8:0] data_d_sigma2m1;
Mul0000000003  u_000000000C_Mul0000000003(.i_data_1(data_sigma2), .i_data_2(data_m1), .o_data(data_d_sigma2m1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig5= data_d_sigma2m1;
 endmodule
