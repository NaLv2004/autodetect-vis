 module PEinterone000000001A (
  i_data_D_inv,
  i_data_m2,
  o_data_v6
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m2;
 output wire [8:0] o_data_v6;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m2;
 assign data_m2= i_data_m2;
 wire [8:0] data_d_D_invm2;
Mul0000000003  u_0000000025_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_m2), .o_data(data_d_D_invm2), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v6= data_d_D_invm2;
 endmodule
