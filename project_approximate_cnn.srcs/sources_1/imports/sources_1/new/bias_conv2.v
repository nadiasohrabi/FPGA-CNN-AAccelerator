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


module bias_conv2#(
parameter DATA_WIDTH = 16,
parameter ImgInW = 12,
parameter ImgInH = 12,
parameter F = 5, //size of the filter
parameter K = 8,    //Number of filter
parameter D = 8 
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
reg [3:0] addr_bias;
integer i,j,count;



    
always @(posedge clk) begin

bias_RAM[0] <= 16'b0010101101000101;
bias_RAM[1] <= 16'b1010100101001101;
bias_RAM[2] <= 16'b0010010011010000;
bias_RAM[3] <= 16'b1011000111111011;
bias_RAM[4] <= 16'b1011010001011111;
bias_RAM[5] <= 16'b1010110111100111;
bias_RAM[6] <= 16'b1010000011000011;
bias_RAM[7] <= 16'b0010000001001101;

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
            4'd0:
            begin
                bias <= bias_RAM[0];            
            end
            4'd1:
            begin
                bias <= bias_RAM[1];
            end
            4'd2:
            begin
                bias <= bias_RAM[2];
            end
            4'd3:
            begin
                bias <= bias_RAM[3];
            end
            4'd4:
            begin
                bias <= bias_RAM[4];
            end
            4'd5:
            begin
                bias <= bias_RAM[5];
            end 
            4'd6:
            begin
                bias <= bias_RAM[6];
            end   
            4'd7:
            begin
                bias <= bias_RAM[7];
            end        
            default:
            begin
                bias <= 16'd0;
            end
            
         endcase
end


floatAdd Add_bias (.mask(mask),.floatA(x), .floatB(bias) , .sum(sum));


endmodule
