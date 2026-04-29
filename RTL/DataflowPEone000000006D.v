 module DataflowPEone000000006D (
  InC65_0_0,
  Inv_sig35_0_0,
  Inv_sig36_0_0,
  Inv_sig37_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC65_0_0;
 input [8:0] Inv_sig35_0_0;
 input [8:0] Inv_sig36_0_0;
 input [8:0] Inv_sig37_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C65_0_0;
 wire [8:0] v_sig35_0_0;
 wire [8:0] v_sig36_0_0;
 wire [8:0] v_sig37_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000023F_Delay0000000001(.i_data(InC65_0_0), .o_data(C65_0_0));
Delay000000003A  u_0000000005_Delay000000003A(.i_data(Inv_sig35_0_0), .o_data(v_sig35_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000022  u_0000000003_Delay0000000022(.i_data(Inv_sig36_0_0), .o_data(v_sig36_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000004D  u_0000000002_Delay000000004D(.i_data(Inv_sig37_0_0), .o_data(v_sig37_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000006D  u_0000000001_PEinterone000000006D(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C65(C65_0_0), .i_data_v_sig35(v_sig35_0_0), .i_data_v_sig36(v_sig36_0_0), .i_data_v_sig37(v_sig37_0_0), .i_rst_n(i_rst_n));
 endmodule
