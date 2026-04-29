 module DataflowPEone000000006E (
  InC66_0_0,
  Ind25_0_0,
  InC67_0_0,
  Inv_sig38_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC66_0_0;
 input [8:0] Ind25_0_0;
 input [8:0] InC67_0_0;
 input [8:0] Inv_sig38_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C66_0_0;
 wire [8:0] d25_0_0;
 wire [8:0] C67_0_0;
 wire [8:0] v_sig38_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000240_Delay0000000001(.i_data(InC66_0_0), .o_data(C66_0_0));
Delay000000004E  u_0000000001_Delay000000004E(.i_data(Ind25_0_0), .o_data(d25_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000241_Delay0000000001(.i_data(InC67_0_0), .o_data(C67_0_0));
Delay000000003A  u_0000000006_Delay000000003A(.i_data(Inv_sig38_0_0), .o_data(v_sig38_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone000000006E  u_0000000001_PEinterone000000006E(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C66(C66_0_0), .i_data_d25(d25_0_0), .i_data_C67(C67_0_0), .i_data_v_sig38(v_sig38_0_0), .i_rst_n(i_rst_n));
 endmodule
