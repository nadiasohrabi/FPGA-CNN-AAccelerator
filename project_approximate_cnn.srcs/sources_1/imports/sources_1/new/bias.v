`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/20/2023 08:55:50 PM
// Design Name: 
// Module Name: bias
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module bias#(
parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5, //size of the filter
parameter K = 4, //Number of filter
parameter D = 4  //Channel
)
(

input clk,reset,start,
input [DATA_WIDTH-1:0] x,
input [10:0] mask,
output [DATA_WIDTH-1:0] sum ,
output reg done_bias

);
  
reg [DATA_WIDTH-1:0] bias_RAM [D-1:0];
reg [DATA_WIDTH-1:0] bias;
reg [1:0] addr_bias;
integer i,j,count;



    
always @(posedge clk) begin

bias_RAM[0] <= 16'b1010111111100100;
bias_RAM[1] <= 16'b1011100000111100;
bias_RAM[2] <= 16'b1011000111000010;
bias_RAM[3] <= 16'b0010101010001110;

if ( reset || ~start ) begin
    i = 0;
    j = 0;
    addr_bias = 0;
    count = 0;
end
else if (start) begin
    done_bias = 1;    
    
    if ( i <= D - 1) begin
    if (j < ImgInW * ImgInH) begin
    addr_bias = i;
    
    j = j + 1;
    end
    else if ( j == ImgInW * ImgInH ) begin
    j = 0;
    i = i + 1;
    end
end

end

case(addr_bias)
            3'd0:
            begin
                bias <= bias_RAM[0];            
            end
            3'd1:
            begin
                bias <= bias_RAM[1];
            end
            3'd2:
            begin
                bias <= bias_RAM[2];
            end
            3'd3:
            begin
                bias <= bias_RAM[3];
            end
            
            default:
            begin
                bias <= 16'd0;
            end
            
         endcase
end


floatAdd Add_bias (.mask(mask), .floatA(x), .floatB(bias) , .sum(sum));


endmodule
