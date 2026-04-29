 module DataflowPEone000000002F (
  InC27_0_0,
  Ind12_0_0,
  Inv_sig17_0_0,
  InC28_0_0,
  Inv7_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC27_0_0;
 input [8:0] Ind12_0_0;
 input [8:0] Inv_sig17_0_0;
 input [8:0] InC28_0_0;
 input [8:0] Inv7_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C27_0_0;
 wire [8:0] d12_0_0;
 wire [8:0] v_sig17_0_0;
 wire [8:0] C28_0_0;
 wire [8:0] v7_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000001A3_Delay0000000001(.i_data(InC27_0_0), .o_data(C27_0_0));
Delay000000002C  u_0000000002_Delay000000002C(.i_data(Ind12_0_0), .o_data(d12_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000029  u_0000000003_Delay0000000029(.i_data(Inv_sig17_0_0), .o_data(v_sig17_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_00000001A4_Delay0000000001(.i_data(InC28_0_0), .o_data(C28_0_0));
Delay000000003E  u_0000000001_Delay000000003E(.i_data(Inv7_0_0), .o_data(v7_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002F  u_0000000001_PEinterone000000002F(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C27(C27_0_0), .i_data_d12(d12_0_0), .i_data_v_sig17(v_sig17_0_0), .i_data_C28(C28_0_0), .i_data_v7(v7_0_0), .i_rst_n(i_rst_n));
 endmodule
