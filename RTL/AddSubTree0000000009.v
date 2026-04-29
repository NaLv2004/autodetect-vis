 module AddSubTree0000000009 (
  i_data,
  o_data,
 i_rst_n,
 i_clk
);
 // Input and Output Ports
 input wire [27-1:0] i_data;
 output wire [9-1:0] o_data;
 input wire i_clk;
 input wire i_rst_n;
 wire [27-1:0] data0;
 assign data0 = i_data;
 wire [18-1:0] data1;
Sub0000000001  u_000000000C_Sub0000000001(.i_data_1(data0[1*9-1:0*9]), .i_data_2(data0[2*9-1:1*9]), .o_data(data1[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [9-1:0] remainder_l1;
Delay0000000009  u_0000000006_Delay0000000009(.i_data(data0[3*9-1:2*9]), .o_data(remainder_l1), .i_clk(i_clk), .i_rst_n(i_rst_n));
FxMatch000000000A  u_0000000002_FxMatch000000000A(.i_data(remainder_l1), .o_data(data1[2*9-1:1*9]));
 wire [9-1:0] data2;
Sub0000000001  u_000000000D_Sub0000000001(.i_data_1(data1[1*9-1:0*9]), .i_data_2(data1[2*9-1:1*9]), .o_data(data2[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data = data2;
 endmodule
