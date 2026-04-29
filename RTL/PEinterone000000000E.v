 module PEinterone000000000E (
  i_data_D_inv,
  i_data_m1,
  o_data_v4
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_D_inv;
 input wire [8:0] i_data_m1;
 output wire [8:0] o_data_v4;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_D_inv;
 assign data_D_inv= i_data_D_inv;
 wire [8:0] data_m1;
 assign data_m1= i_data_m1;
 wire [8:0] data_d_D_invm1;
Mul0000000003  u_000000000F_Mul0000000003(.i_data_1(data_D_inv), .i_data_2(data_m1), .o_data(data_d_D_invm1), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data_v4= data_d_D_invm1;
 endmodule
