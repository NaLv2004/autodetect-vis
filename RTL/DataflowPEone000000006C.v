 module DataflowPEone000000006C (
  InC64_0_0,
  Ind24_0_0,
  Inv_sig34_0_0,
  InC65_0_0,
  Ind26_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC64_0_0;
 input [8:0] Ind24_0_0;
 input [8:0] Inv_sig34_0_0;
 input [8:0] InC65_0_0;
 input [8:0] Ind26_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C64_0_0;
 wire [8:0] d24_0_0;
 wire [8:0] v_sig34_0_0;
 wire [8:0] C65_0_0;
 wire [8:0] d26_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000023D_Delay0000000001(.i_data(InC64_0_0), .o_data(C64_0_0));
Delay0000000046  u_0000000002_Delay0000000046(.i_data(Ind24_0_0), .o_data(d24_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001E  u_0000000005_Delay000000001E(.i_data(Inv_sig34_0_0), .o_data(v_sig34_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000023E_Delay0000000001(.i_data(InC65_0_0), .o_data(C65_0_0));
Delay000000004D  u_0000000001_Delay000000004D(.i_data(Ind26_0_0), .o_data(d26_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000006C  u_0000000001_PEinterone000000006C(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C64(C64_0_0), .i_data_d24(d24_0_0), .i_data_v_sig34(v_sig34_0_0), .i_data_C65(C65_0_0), .i_data_d26(d26_0_0), .i_rst_n(i_rst_n));
 endmodule
