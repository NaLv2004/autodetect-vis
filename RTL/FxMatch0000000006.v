 module FxMatch0000000006 (
     i_data, o_data
 , i_clk
 , i_rst_n
 );
 input wire [9-1:0] i_data;     // Input data
 output wire [9-1:0] o_data;   // Output data
 input wire i_clk;                        // Clock
 input wire i_rst_n;                      // Reset, negative effective
 //
 wire [9-1:0] i_data_eq;
 assign i_data_eq = i_data;
 wire [9-1:0] o_data_eq;
 // Quantization Stage
 // Perfect LSB match
 wire [9-1:0] op_quan; // Quantization output
 assign op_quan = i_data_eq;
 // Overflow Stage
 // Perfect MSB match
 assign o_data_eq = op_quan;
 wire [9-1:0] o_data_trunc;
 assign o_data_trunc = o_data_eq;
Delay0000000009  u_0000000003_Delay0000000009(.i_data(o_data_trunc), .o_data(o_data), .i_clk(i_clk), .i_rst_n(i_rst_n));
 endmodule
