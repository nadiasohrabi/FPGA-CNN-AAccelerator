`timescale 1ns / 1ps

module ReLU1#(
parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5, //size of the filter
parameter K = 4,
parameter D = 4  
)
(
input [DATA_WIDTH-1:0] input_relu,
input clk,
input enable,
output reg [DATA_WIDTH-1:0] output_relu,
output reg write_strobe
    );

reg start = 1; 

always@(posedge clk) begin
if (start) begin
    if (input_relu[15] == 1) begin
      output_relu = 0;
      write_strobe = 1;
    end
    else if (input_relu[15] == 0)  begin
      output_relu = input_relu;
      write_strobe = 1;
    end 
 end
end
endmodule
