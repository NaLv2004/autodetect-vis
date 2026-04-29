 module Delay000000002D (
    i_data, o_data
    , i_clk
    , i_rst_n
 );
 // Input and output ports
 input [9-1:0] i_data;
 output [9-1:0] o_data;
 input i_clk;
 input i_rst_n;
 reg [9-1:0] data_d [0:8-1];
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
 assign o_data = data_d[8-1];
 endmodule
