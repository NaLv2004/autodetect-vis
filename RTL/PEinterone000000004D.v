 module PEinterone000000004D (
  i_data_sigma2,
  i_data_d20,
  o_data_v_sig29
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_d20;
 output wire [8:0] o_data_v_sig29;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_d20;
 assign data_d20= i_data_d20;
 wire [8:0] data_d_sigma2d20;
Mul0000000002  u_0000000072_Mul0000000002(.i_data_1(data_sigma2), .i_data_2(data_d20), .o_data(data_d_sigma2d20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig29= data_d_sigma2d20;
 endmodule
