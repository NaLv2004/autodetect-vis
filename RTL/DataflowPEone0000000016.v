 module DataflowPEone0000000016 (
  InC13_0_0,
  Inv_sig8_0_0,
  InC14_0_0,
  Inv4_0_0,
  InC15_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC13_0_0;
 input [8:0] Inv_sig8_0_0;
 input [8:0] InC14_0_0;
 input [8:0] Inv4_0_0;
 input [8:0] InC15_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] C13_0_0;
 wire [8:0] v_sig8_0_0;
 wire [8:0] C14_0_0;
 wire [8:0] v4_0_0;
 wire [8:0] C15_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000102_Delay0000000001(.i_data(InC13_0_0), .o_data(C13_0_0));
Delay0000000023  u_0000000001_Delay0000000023(.i_data(Inv_sig8_0_0), .o_data(v_sig8_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000103_Delay0000000001(.i_data(InC14_0_0), .o_data(C14_0_0));
Delay0000000024  u_0000000001_Delay0000000024(.i_data(Inv4_0_0), .o_data(v4_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000104_Delay0000000001(.i_data(InC15_0_0), .o_data(C15_0_0));
PEinterone0000000016  u_0000000001_PEinterone0000000016(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_C13(C13_0_0), .i_data_v_sig8(v_sig8_0_0), .i_data_C14(C14_0_0), .i_data_v4(v4_0_0), .i_data_C15(C15_0_0), .i_rst_n(i_rst_n));
 endmodule
