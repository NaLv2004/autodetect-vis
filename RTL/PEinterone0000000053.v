 module PEinterone0000000053 (
  i_data_sigma2,
  i_data_v15,
  o_data_v_sig33
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_sigma2;
 input wire [8:0] i_data_v15;
 output wire [8:0] o_data_v_sig33;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_sigma2;
 assign data_sigma2= i_data_sigma2;
 wire [8:0] data_v15;
 assign data_v15= i_data_v15;
 wire [8:0] data_d_sigma2v15;
Mul0000000002  u_0000000078_Mul0000000002(.i_data_1(data_sigma2), .i_data_2(data_v15), .o_data(data_d_sigma2v15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v_sig33= data_d_sigma2v15;
 endmodule
