 module DataflowPEone0000000043 (
  InC41_0_0,
  Inv_sig21_0_0,
  Inv_sig22_0_0,
  InC42_0_0,
  Ind17_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC41_0_0;
 input [8:0] Inv_sig21_0_0;
 input [8:0] Inv_sig22_0_0;
 input [8:0] InC42_0_0;
 input [8:0] Ind17_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C41_0_0;
 wire [8:0] v_sig21_0_0;
 wire [8:0] v_sig22_0_0;
 wire [8:0] C42_0_0;
 wire [8:0] d17_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000203_Delay0000000001(.i_data(InC41_0_0), .o_data(C41_0_0));
Delay0000000048  u_0000000001_Delay0000000048(.i_data(Inv_sig21_0_0), .o_data(v_sig21_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000025  u_0000000004_Delay0000000025(.i_data(Inv_sig22_0_0), .o_data(v_sig22_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000204_Delay0000000001(.i_data(InC42_0_0), .o_data(C42_0_0));
Delay0000000028  u_0000000002_Delay0000000028(.i_data(Ind17_0_0), .o_data(d17_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000043  u_0000000001_PEinterone0000000043(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C41(C41_0_0), .i_data_v_sig21(v_sig21_0_0), .i_data_v_sig22(v_sig22_0_0), .i_data_C42(C42_0_0), .i_data_d17(d17_0_0), .i_rst_n(i_rst_n));
 endmodule
