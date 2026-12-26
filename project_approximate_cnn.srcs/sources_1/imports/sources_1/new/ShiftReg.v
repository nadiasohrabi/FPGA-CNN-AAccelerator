`timescale 1ns / 1ps


module ShiftReg#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5,   // SIZE OF FILTER
parameter K = 4  //Number of filter
)
(

input [DATA_WIDTH-1:0] x,
input clk,
input [4:0] count1,
output reg [DATA_WIDTH-1:0] o1,o2,o3,o4,o5,o6,o7,o8,o9,o10,o11,o12,o13,o14,o15,o16,o17,o18,o19,o20,o21,o22,o23,o24,o25

);
    
reg [DATA_WIDTH-1:0] Register [0:((F-1)*ImgInH+F)-1];
integer i;

    
    
always @(posedge clk)
    begin
    Register[((F-1)*ImgInH+F)-1] <= x;
   
    for(i=0; i < ((F-1)*ImgInH+F)-1; i = i + 1)
        begin
        Register[i] <= Register[i+1];
    end
    
    
    o1 <= Register[0];
    o2 <= Register[1];
    o3 <= Register[2];
    o4 <= Register[3];
    o5 <= Register[4];
    
    o6 <= Register[28];
    o7 <= Register[29];
    o8 <= Register[30];
    o9 <= Register[31];
    o10 <= Register[32];
    
    o11 <= Register[56];
    o12 <= Register[57];
    o13 <= Register[58];
    o14 <= Register[59];
    o15 <= Register[60];
    
    o16 <= Register[84];
    o17 <= Register[85];
    o18 <= Register[86];
    o19 <= Register[87]; 
    o20 <= Register[88];
    
    o21 <= Register[112];
    o22 <= Register[113];
    o23 <= Register[114];
    o24 <= Register[115]; 
    o25 <= Register[116];
     
     
    end
    
    
endmodule
