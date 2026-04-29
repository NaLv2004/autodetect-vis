 module AddSubTree0000000003 (
  i_data,
  o_data,
 i_rst_n,
 i_clk
);
 // Input and Output Ports
 input wire [18-1:0] i_data;
 output wire [9-1:0] o_data;
 input wire i_clk;
 input wire i_rst_n;
 wire [18-1:0] data0;
 assign data0 = i_data;
 wire [9-1:0] data1;
Sub0000000001  u_0000000004_Sub0000000001(.i_data_1(data0[1*9-1:0*9]), .i_data_2(data0[2*9-1:1*9]), .o_data(data1[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data = data1;
 endmodule
