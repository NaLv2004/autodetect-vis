 module Sub0000000001 (
 i_data_1,
 i_data_2,
 o_data
 , i_rst_n
 , i_clk
);
 // Input and Output Ports
 input wire [9-1:0] i_data_1;
 input wire [9-1:0] i_data_2;
 output wire [9-1:0] o_data;
 // Internal interface
 wire [9-1:0] data_1;
 wire [9-1:0] data_2;
 input wire i_clk;
 input wire i_rst_n;
 assign data_1 = i_data_1;
 assign data_2 = i_data_2;
 // Minus data_2_minus
 wire [9:0] data_2_minus;
 assign data_2_minus =  ~{data_2[9-1], data_2} + 1'b1;
 wire [11-1:0] data_1_fixed;
 wire [11-1:0] data_2_fixed;
FxMatch0000000007  u_0000000001_FxMatch0000000007(.i_data(data_1), .o_data(data_1_fixed));
FxMatch0000000008  u_0000000001_FxMatch0000000008(.i_data(data_2_minus), .o_data(data_2_fixed));
 wire [11-1:0] result_unfixed;
 wire [9-1:0] result_fixed;
 assign result_unfixed = data_1_fixed + data_2_fixed;
FxMatch0000000009  u_0000000001_FxMatch0000000009(.i_data(result_unfixed), .o_data(result_fixed));
Delay0000000009  u_0000000004_Delay0000000009(.i_data(result_fixed), .o_data(o_data), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
