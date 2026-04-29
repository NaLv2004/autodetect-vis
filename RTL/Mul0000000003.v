 module Mul0000000003 (
 i_data_1, i_data_2, o_data
    ,i_clk
    , i_rst_n
 );
 input wire [8:0] i_data_1;
 input wire [8:0] i_data_2;
 output wire [8:0] o_data;
 input wire i_clk;
 input wire i_rst_n;
 wire [8:0] data_1;
 wire [8:0] data_2;
 assign data_1 = i_data_1;
 assign data_2 = i_data_2;
 wire [8:0] data_1_abs;
 wire [8:0] data_2_abs;
 wire [17:0] data_mul_ures;
 assign data_1_abs = data_1[8] ? {~data_1[8:0] + 1'b1} : data_1;
 assign data_2_abs = data_2[8] ? {~data_2[8:0] + 1'b1} : data_2;
 assign data_mul_ures = data_1_abs * data_2_abs;
 wire res_sign;
 wire [18:0] data_mul_res;
 assign res_sign = data_1[8] ^ data_2[8];
 assign data_mul_res = res_sign ? {~{1'b0, data_mul_ures[17:0]} + 1'b1} : {1'b0, data_mul_ures};
 wire [8:0] result_fixed;
FxMatch0000000005  u_0000000001_FxMatch0000000005(.i_data(data_mul_res), .o_data(result_fixed));
Delay0000000009  u_0000000002_Delay0000000009(.i_data(result_fixed), .o_data(o_data), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
