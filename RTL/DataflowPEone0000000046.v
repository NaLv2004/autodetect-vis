 module DataflowPEone0000000046 (
  InC46_0_0,
  Inv11_0_0,
 Outx4_0_0,
  i_clk
 , i_rst_n
 );
 input wire i_clk;
 input wire i_rst_n;
 input [8:0] InC46_0_0;
 input [8:0] Inv11_0_0;
  // Output Signals
 output [8:0] Outx4_0_0;
 wire [8:0] C46_0_0;
 wire [8:0] v11_0_0;
 // Assign Input to edge PEs
Delay0000000001  u_0000000209_Delay0000000001(.i_data(InC46_0_0), .o_data(C46_0_0));
Delay000000003F  u_0000000002_Delay000000003F(.i_data(Inv11_0_0), .o_data(v11_0_0), .i_clk(i_clk), .i_rst_n(i_rst_n));
PEinterone0000000046  u_0000000001_PEinterone0000000046(.o_data_x4(Outx4_0_0), .i_clk(i_clk), .i_data_C46(C46_0_0), .i_data_v11(v11_0_0), .i_rst_n(i_rst_n));
 endmodule
