 module Delay000000003F (
    i_data, o_data
    , i_clk
    , i_rst_n
 );
 // Input and output ports
 input [9-1:0] i_data;
 output [9-1:0] o_data;
 input i_clk;
 input i_rst_n;
 reg [9-1:0] data_d [0:18-1];
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[0] <= 9'b0;
     end
     else begin
         data_d[0] <= i_data;
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[1] <= 9'b0;
     end
     else begin
         data_d[1] <= data_d[0];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[2] <= 9'b0;
     end
     else begin
         data_d[2] <= data_d[1];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[3] <= 9'b0;
     end
     else begin
         data_d[3] <= data_d[2];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[4] <= 9'b0;
     end
     else begin
         data_d[4] <= data_d[3];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[5] <= 9'b0;
     end
     else begin
         data_d[5] <= data_d[4];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[6] <= 9'b0;
     end
     else begin
         data_d[6] <= data_d[5];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[7] <= 9'b0;
     end
     else begin
         data_d[7] <= data_d[6];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[8] <= 9'b0;
     end
     else begin
         data_d[8] <= data_d[7];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[9] <= 9'b0;
     end
     else begin
         data_d[9] <= data_d[8];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[10] <= 9'b0;
     end
     else begin
         data_d[10] <= data_d[9];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[11] <= 9'b0;
     end
     else begin
         data_d[11] <= data_d[10];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[12] <= 9'b0;
     end
     else begin
         data_d[12] <= data_d[11];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[13] <= 9'b0;
     end
     else begin
         data_d[13] <= data_d[12];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[14] <= 9'b0;
     end
     else begin
         data_d[14] <= data_d[13];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[15] <= 9'b0;
     end
     else begin
         data_d[15] <= data_d[14];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[16] <= 9'b0;
     end
     else begin
         data_d[16] <= data_d[15];
     end
 end
 always @(posedge i_clk, negedge i_rst_n) begin
     if (~i_rst_n) begin
         data_d[17] <= 9'b0;
     end
     else begin
         data_d[17] <= data_d[16];
     end
 end
 assign o_data = data_d[18-1];
 endmodule
