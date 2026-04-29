 module DataflowPEone0000000071 (
  InC70_0_0,
  Inv_sig41_0_0,
  InC71_0_0,
  Inm5_0_0,
  InC72_0_0,
  Inv21_0_0,
 Outx6_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC70_0_0;
 input [8:0] Inv_sig41_0_0;
 input [8:0] InC71_0_0;
 input [8:0] Inm5_0_0;
 input [8:0] InC72_0_0;
 input [8:0] Inv21_0_0;
  // Output Signals
 output [8:0] Outx6_0_0;
 wire [8:0] C70_0_0;
 wire [8:0] v_sig41_0_0;
 wire [8:0] C71_0_0;
 wire [8:0] m5_0_0;
 wire [8:0] C72_0_0;
 wire [8:0] v21_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000247_Delay0000000001(.i_data(InC70_0_0), .o_data(C70_0_0));
Delay0000000026  u_0000000008_Delay0000000026(.i_data(Inv_sig41_0_0), .o_data(v_sig41_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000248_Delay0000000001(.i_data(InC71_0_0), .o_data(C71_0_0));
Delay000000004F  u_0000000001_Delay000000004F(.i_data(Inm5_0_0), .o_data(m5_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000249_Delay0000000001(.i_data(InC72_0_0), .o_data(C72_0_0));
Delay0000000027  u_0000000007_Delay0000000027(.i_data(Inv21_0_0), .o_data(v21_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000071  u_0000000001_PEinterone0000000071(.o_data_x6(Outx6_0_0), .i_clk(i_clk), .i_data_C70(C70_0_0), .i_data_v_sig41(v_sig41_0_0), .i_data_C71(C71_0_0), .i_data_m5(m5_0_0), .i_data_C72(C72_0_0), .i_data_v21(v21_0_0), .i_rst_n(i_rst_n));
 endmodule
