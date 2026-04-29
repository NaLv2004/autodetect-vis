 module PEinterone0000000033 (
  i_data_sigma2,
  i_data_d13,
  o_data_v_sig18
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_d13;
 output wire [8:0] o_data_v_sig18;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_d13;
 assign data_d13= i_data_d13;
 wire [8:0] data_d_sigma2d13;
Mul0000000002  u_000000004C_Mul0000000002(.i_data_1(data_sigma2), .i_data_2(data_d13), .o_data(data_d_sigma2d13), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig18= data_d_sigma2d13;
 endmodule
