 module DataflowPEone0000000042 (
  InC40_0_0,
  Inm3_0_0,
  InC41_0_0,
  Ind16_0_0,
  Inv_sig20_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC40_0_0;
 input [8:0] Inm3_0_0;
 input [8:0] InC41_0_0;
 input [8:0] Ind16_0_0;
 input [8:0] Inv_sig20_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C40_0_0;
 wire [8:0] m3_0_0;
 wire [8:0] C41_0_0;
 wire [8:0] d16_0_0;
 wire [8:0] v_sig20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000201_Delay0000000001(.i_data(InC40_0_0), .o_data(C40_0_0));
Delay0000000024  u_0000000002_Delay0000000024(.i_data(Inm3_0_0), .o_data(m3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000202_Delay0000000001(.i_data(InC41_0_0), .o_data(C41_0_0));
Delay0000000025  u_0000000003_Delay0000000025(.i_data(Ind16_0_0), .o_data(d16_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000023  u_0000000004_Delay0000000023(.i_data(Inv_sig20_0_0), .o_data(v_sig20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000042  u_0000000001_PEinterone0000000042(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C40(C40_0_0), .i_data_m3(m3_0_0), .i_data_C41(C41_0_0), .i_data_d16(d16_0_0), .i_data_v_sig20(v_sig20_0_0), .i_rst_n(i_rst_n));
 endmodule
