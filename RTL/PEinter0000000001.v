 module PEinter0000000001 (
 i_data_1, i_data_2, i_data_3, o_data
    ,i_sel
 );
 input wire [8:0] i_data_1;
 input wire [8:0] i_data_2;
 input wire [8:0] i_data_3;
 output wire [8:0] o_data;
 input wire i_sel;
 wire [8:0] data_1;
 wire [8:0] data_2;
 wire [8:0] data_3;
 assign data_1 = i_data_1;
 assign data_2 = i_data_2;
 assign data_3 = i_data_3;
 wire [8:0] mul_result;
Mul0000000001  u_0000000001_Mul0000000001(.i_data_1(data_1), .i_data_2(data_2), .o_data(mul_result));
 wire [8:0] result_fixed;
Add0000000001  u_0000000001_Add0000000001(.i_data_1(mul_result), .i_data_2(data_3), .o_data(result_fixed));
 assign o_data = (i_sel == 1'b1) ? mul_result : result_fixed;
 endmodule
