 module DataflowPEone000000002C (
  InC23_0_0,
  Inv_sig12_0_0,
  InC7_0_0,
  Ind11_0_0,
  Inv_sig13_0_0,
 Outx3_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC23_0_0;
 input [8:0] Inv_sig12_0_0;
 input [8:0] InC7_0_0;
 input [8:0] Ind11_0_0;
 input [8:0] Inv_sig13_0_0;
  // Output Signals
 output [8:0] Outx3_0_0;
 wire [8:0] C23_0_0;
 wire [8:0] v_sig12_0_0;
 wire [8:0] C7_0_0;
 wire [8:0] d11_0_0;
 wire [8:0] v_sig13_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000019D_Delay0000000001(.i_data(InC23_0_0), .o_data(C23_0_0));
Delay0000000023  u_0000000003_Delay0000000023(.i_data(Inv_sig12_0_0), .o_data(v_sig12_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000019E_Delay0000000001(.i_data(InC7_0_0), .o_data(C7_0_0));
Delay0000000021  u_0000000002_Delay0000000021(.i_data(Ind11_0_0), .o_data(d11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000022  u_0000000002_Delay0000000022(.i_data(Inv_sig13_0_0), .o_data(v_sig13_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000002C  u_0000000001_PEinterone000000002C(.o_data_x3(Outx3_0_0), .i_clk(i_clk), .i_data_C23(C23_0_0), .i_data_v_sig12(v_sig12_0_0), .i_data_C7(C7_0_0), .i_data_d11(d11_0_0), .i_data_v_sig13(v_sig13_0_0), .i_rst_n(i_rst_n));
 endmodule
