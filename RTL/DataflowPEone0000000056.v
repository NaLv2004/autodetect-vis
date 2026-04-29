 module DataflowPEone0000000056 (
  InC49_0_0,
  Inv_sig26_0_0,
  InC50_0_0,
  Ind18_0_0,
  InC51_0_0,
  Ind20_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC49_0_0;
 input [8:0] Inv_sig26_0_0;
 input [8:0] InC50_0_0;
 input [8:0] Ind18_0_0;
 input [8:0] InC51_0_0;
 input [8:0] Ind20_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C49_0_0;
 wire [8:0] v_sig26_0_0;
 wire [8:0] C50_0_0;
 wire [8:0] d18_0_0;
 wire [8:0] C51_0_0;
 wire [8:0] d20_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000021C_Delay0000000001(.i_data(InC49_0_0), .o_data(C49_0_0));
Delay000000001E  u_0000000004_Delay000000001E(.i_data(Inv_sig26_0_0), .o_data(v_sig26_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000021D_Delay0000000001(.i_data(InC50_0_0), .o_data(C50_0_0));
Delay000000001D  u_0000000003_Delay000000001D(.i_data(Ind18_0_0), .o_data(d18_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_000000021E_Delay0000000001(.i_data(InC51_0_0), .o_data(C51_0_0));
Delay0000000038  u_0000000004_Delay0000000038(.i_data(Ind20_0_0), .o_data(d20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000056  u_0000000001_PEinterone0000000056(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C49(C49_0_0), .i_data_v_sig26(v_sig26_0_0), .i_data_C50(C50_0_0), .i_data_d18(d18_0_0), .i_data_C51(C51_0_0), .i_data_d20(d20_0_0), .i_rst_n(i_rst_n));
 endmodule
