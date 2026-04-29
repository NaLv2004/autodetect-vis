 module PEinterone0000000054 (
  i_data_D_inv,
  i_data_v15,
  o_data_v17
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_v15;
 output wire [8:0] o_data_v17;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_v15;
 assign data_v15= i_data_v15;
 wire [8:0] data_d_D_invv15;
Mul0000000002  u_0000000079_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_v15), .o_data(data_d_D_invv15), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v17= data_d_D_invv15;
 endmodule
