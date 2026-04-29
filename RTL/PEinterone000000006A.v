 module PEinterone000000006A (
  i_data_D_inv,
  i_data_v20,
  o_data_v21
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_v20;
 output wire [8:0] o_data_v21;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_v20;
 assign data_v20= i_data_v20;
 wire [8:0] data_d_D_invv20;
Mul0000000002  u_000000009B_Mul0000000002(.i_data_1(data_D_inv), .i_data_2(data_v20), .o_data(data_d_D_invv20), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v21= data_d_D_invv20;
 endmodule
