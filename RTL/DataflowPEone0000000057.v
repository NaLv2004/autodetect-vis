 module DataflowPEone0000000057 (
  InC51_0_0,
  Inv_sig27_0_0,
  InC52_0_0,
  Ind20_0_0,
  InC53_0_0,
  Ind21_0_0,
 Outx5_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC51_0_0;
 input [8:0] Inv_sig27_0_0;
 input [8:0] InC52_0_0;
 input [8:0] Ind20_0_0;
 input [8:0] InC53_0_0;
 input [8:0] Ind21_0_0;
  // Output Signals
 output [8:0] Outx5_0_0;
 wire [8:0] C51_0_0;
 wire [8:0] v_sig27_0_0;
 wire [8:0] C52_0_0;
 wire [8:0] d20_0_0;
 wire [8:0] C53_0_0;
 wire [8:0] d21_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_000000021F_Delay0000000001(.i_data(InC51_0_0), .o_data(C51_0_0));
Delay0000000039  u_0000000003_Delay0000000039(.i_data(Inv_sig27_0_0), .o_data(v_sig27_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000220_Delay0000000001(.i_data(InC52_0_0), .o_data(C52_0_0));
Delay0000000047  u_0000000002_Delay0000000047(.i_data(Ind20_0_0), .o_data(d20_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
Delay0000000001  u_0000000221_Delay0000000001(.i_data(InC53_0_0), .o_data(C53_0_0));
Delay000000003A  u_0000000003_Delay000000003A(.i_data(Ind21_0_0), .o_data(d21_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000057  u_0000000001_PEinterone0000000057(.o_data_x5(Outx5_0_0), .i_clk(i_clk), .i_data_C51(C51_0_0), .i_data_v_sig27(v_sig27_0_0), .i_data_C52(C52_0_0), .i_data_d20(d20_0_0), .i_data_C53(C53_0_0), .i_data_d21(d21_0_0), .i_rst_n(i_rst_n));
 endmodule
