 module DataflowPEone000000005A (
  InC56_0_0,
  Ind20_0_0,
  Inv_sig32_0_0,
  InC57_0_0,
  Inv15_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC56_0_0;
 input [8:0] Ind20_0_0;
 input [8:0] Inv_sig32_0_0;
 input [8:0] InC57_0_0;
 input [8:0] Inv15_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C56_0_0;
 wire [8:0] d20_0_0;
 wire [8:0] v_sig32_0_0;
 wire [8:0] C57_0_0;
 wire [8:0] v15_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000225_Delay0000000001(.i_data(InC56_0_0), .o_data(C56_0_0));
Delay000000003C  u_0000000003_Delay000000003C(.i_data(Ind20_0_0), .o_data(d20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000027  u_0000000006_Delay0000000027(.i_data(Inv_sig32_0_0), .o_data(v_sig32_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000226_Delay0000000001(.i_data(InC57_0_0), .o_data(C57_0_0));
Delay000000004C  u_0000000001_Delay000000004C(.i_data(Inv15_0_0), .o_data(v15_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000005A  u_0000000001_PEinterone000000005A(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C56(C56_0_0), .i_data_d20(d20_0_0), .i_data_v_sig32(v_sig32_0_0), .i_data_C57(C57_0_0), .i_data_v15(v15_0_0), .i_rst_n(i_rst_n));
 endmodule
