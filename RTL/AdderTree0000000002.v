 module AdderTree0000000002 (
  i_data,
  o_data,
 i_rst_n,
 i_clk
);
 // Input and Output Ports
 input wire [144-1:0] i_data;
 output wire [9-1:0] o_data;
 input wire i_clk;
 input wire i_rst_n;
 wire [144-1:0] data0;
 assign data0 = i_data;
 wire [72-1:0] data1;
Add0000000002  u_0000000002_Add0000000002(.i_data_1(data0[1*9-1:0*9]), .i_data_2(data0[2*9-1:1*9]), .o_data(data1[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000003_Add0000000002(.i_data_1(data0[3*9-1:2*9]), .i_data_2(data0[4*9-1:3*9]), .o_data(data1[2*9-1:1*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000004_Add0000000002(.i_data_1(data0[5*9-1:4*9]), .i_data_2(data0[6*9-1:5*9]), .o_data(data1[3*9-1:2*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000005_Add0000000002(.i_data_1(data0[7*9-1:6*9]), .i_data_2(data0[8*9-1:7*9]), .o_data(data1[4*9-1:3*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000006_Add0000000002(.i_data_1(data0[9*9-1:8*9]), .i_data_2(data0[10*9-1:9*9]), .o_data(data1[5*9-1:4*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000007_Add0000000002(.i_data_1(data0[11*9-1:10*9]), .i_data_2(data0[12*9-1:11*9]), .o_data(data1[6*9-1:5*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000008_Add0000000002(.i_data_1(data0[13*9-1:12*9]), .i_data_2(data0[14*9-1:13*9]), .o_data(data1[7*9-1:6*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_0000000009_Add0000000002(.i_data_1(data0[15*9-1:14*9]), .i_data_2(data0[16*9-1:15*9]), .o_data(data1[8*9-1:7*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [36-1:0] data2;
Add0000000003  u_0000000001_Add0000000003(.i_data_1(data1[1*9-1:0*9]), .i_data_2(data1[2*9-1:1*9]), .o_data(data2[1*9-1:0*9]));
Add0000000003  u_0000000002_Add0000000003(.i_data_1(data1[3*9-1:2*9]), .i_data_2(data1[4*9-1:3*9]), .o_data(data2[2*9-1:1*9]));
Add0000000003  u_0000000003_Add0000000003(.i_data_1(data1[5*9-1:4*9]), .i_data_2(data1[6*9-1:5*9]), .o_data(data2[3*9-1:2*9]));
Add0000000003  u_0000000004_Add0000000003(.i_data_1(data1[7*9-1:6*9]), .i_data_2(data1[8*9-1:7*9]), .o_data(data2[4*9-1:3*9]));
 wire [18-1:0] data3;
Add0000000002  u_000000000A_Add0000000002(.i_data_1(data2[1*9-1:0*9]), .i_data_2(data2[2*9-1:1*9]), .o_data(data3[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
Add0000000002  u_000000000B_Add0000000002(.i_data_1(data2[3*9-1:2*9]), .i_data_2(data2[4*9-1:3*9]), .o_data(data3[2*9-1:1*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 wire [9-1:0] data4;
Add0000000002  u_000000000C_Add0000000002(.i_data_1(data3[1*9-1:0*9]), .i_data_2(data3[2*9-1:1*9]), .o_data(data4[1*9-1:0*9]), .i_clk(i_clk), .i_rst_n(i_rst_n));
 assign o_data = data4;
 endmodule
