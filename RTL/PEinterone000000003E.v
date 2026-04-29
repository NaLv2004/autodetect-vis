 module PEinterone000000003E (
  i_data_D_inv,
  i_data_v11,
  o_data_v13
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_v11;
 output wire [8:0] o_data_v13;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_v11;
 assign data_v11= i_data_v11;
 wire [8:0] data_d_D_invv11;
Mul0000000002  u_0000000057_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_v11), .o_data(data_d_D_invv11), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v13= data_d_D_invv11;
 endmodule
