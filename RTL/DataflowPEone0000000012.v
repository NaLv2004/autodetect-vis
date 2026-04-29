 module DataflowPEone0000000012 (
  InC8_0_0,
  Ind5_0_0,
  Inv_sig2_0_0,
  Inv_sig3_0_0,
 Outx2_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC8_0_0;
 input [8:0] Ind5_0_0;
 input [8:0] Inv_sig2_0_0;
 input [8:0] Inv_sig3_0_0;
  // Output Signals
 output [8:0] Outx2_0_0;
 wire [8:0] C8_0_0;
 wire [8:0] d5_0_0;
 wire [8:0] v_sig2_0_0;
 wire [8:0] v_sig3_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_00000000FB_Delay0000000001(.i_data(InC8_0_0), .o_data(C8_0_0));
Delay000000001A  u_0000000001_Delay000000001A(.i_data(Ind5_0_0), .o_data(d5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001B  u_0000000001_Delay000000001B(.i_data(Inv_sig2_0_0), .o_data(v_sig2_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay000000001C  u_0000000001_Delay000000001C(.i_data(Inv_sig3_0_0), .o_data(v_sig3_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000012  u_0000000001_PEinterone0000000012(.o_data_x2(Outx2_0_0), .i_clk(i_clk), .i_data_C8(C8_0_0), .i_data_d5(d5_0_0), .i_data_v_sig2(v_sig2_0_0), .i_data_v_sig3(v_sig3_0_0), .i_rst_n(i_rst_n));
 endmodule
