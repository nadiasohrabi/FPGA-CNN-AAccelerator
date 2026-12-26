`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/01/2023 09:03:48 PM
// Design Name: 
// Module Name: MAX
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


module MAX#(
parameter DATA_WIDTH = 16,
parameter F = 5  // SIZE OF FILTER

)(

input [DATA_WIDTH-1:0] w1,
input [DATA_WIDTH-1:0] w2,
input [DATA_WIDTH-1:0] w3,
input [DATA_WIDTH-1:0] w4,
input [DATA_WIDTH-1:0] w5,
input [DATA_WIDTH-1:0] w6,
input [DATA_WIDTH-1:0] w7,
input [DATA_WIDTH-1:0] w8,
input [DATA_WIDTH-1:0] w9,
input [DATA_WIDTH-1:0] w10,
input [DATA_WIDTH-1:0] w11,
input [DATA_WIDTH-1:0] w12,
input [DATA_WIDTH-1:0] w13,
input [DATA_WIDTH-1:0] w14,
input [DATA_WIDTH-1:0] w15,
input [DATA_WIDTH-1:0] w16,
input [DATA_WIDTH-1:0] w17,
input [DATA_WIDTH-1:0] w18,
input [DATA_WIDTH-1:0] w19,
input [DATA_WIDTH-1:0] w20,
input [DATA_WIDTH-1:0] w21,
input [DATA_WIDTH-1:0] w22,
input [DATA_WIDTH-1:0] w23,
input [DATA_WIDTH-1:0] w24,
input [DATA_WIDTH-1:0] w25,
input clk,
input enable,
output reg [DATA_WIDTH-1:0] result_max
);

reg [DATA_WIDTH-1:0] temp1,temp2,temp3,temp4,temp5,temp6,temp7,temp8,temp9,temp10,temp11,temp12;
reg [DATA_WIDTH-1:0] MAX1,MAX2,MAX3,MAX4,MAX5,MAX6;
reg [DATA_WIDTH-1:0] result1,result2,result3,result4,result5;

always @ (posedge clk)
    begin
    
    
        if(enable ) begin
               if( w1[14:10] > w2[14:10]) begin
                    temp1 = w1;
               end else if (w1[14:10] == w2[14:10] && {1'b1,w1[9:0]} > {1'b1,w2[9:0]}) begin
                    temp1 = w1;
               end else begin
                    temp1 = w2;
               end
               if( w3[14:10] > w4[14:10] ) begin
                    temp2 = w3;
               end else if (w3[14:10] == w4[14:10] && {1'b1,w3[9:0]} > {1'b1,w4[9:0]}) begin
                   temp2 = w3;
               end else begin
                   temp2 = w4;
               end
                if ( w5[14:10] > w6[14:10]) begin
                     temp3 = w5;
               end else if (w5[14:10] == w6[14:10] && {1'b1,w5[9:0]} > {1'b1,w6[9:0]}) begin
                     temp3 = w5;
               end else begin
                     temp3 = w6;
               end
                if ( w7[14:10] > w8[14:10]) begin
                     temp4 = w7;
                end else if (w7[14:10] == w8[14:10] && {1'b1,w7[9:0]} > {1'b1,w8[9:0]}) begin
                     temp4 = w7;
                end else begin
                     temp4 = w8;
                end
                if ( w9[14:10] > w10[14:10] ) begin
                     temp5 = w9;
                end else if (w9[14:10] == w10[14:10] && {1'b1,w9[9:0]} > {1'b1,w10[9:0]}) begin
                     temp5 = w9;
                end else begin
                     temp5 = w10;
                end
                if ( w11[14:10] > w12[14:10]) begin
                     temp6 = w11;
                end else if (w11[14:10] == w12[14:10] && {1'b1,w11[9:0]} > {1'b1,w12[9:0]}) begin
                     temp6 = w11;
                end else begin
                     temp6 = w12;
                end
                if ( w13[14:10] > w14[14:10] ) begin
                     temp7 = w13;
                end else if (w13[14:10] == w14[14:10] && {1'b1,w13[9:0]} > {1'b1,w14[9:0]}) begin
                     temp7 = w13;
                end else begin
                     temp7 = w14;
                end
                if ( w15[14:10] > w16[14:10] ) begin
                     temp8 = w15;
                end else if (w15[14:10] == w16[14:10] && {1'b1,w15[9:0]} > {1'b1,w16[9:0]}) begin
                     temp8 = w9;
                end else begin
                     temp8 = w16;
                end
                if ( w17[14:10] > w18[14:10] ) begin
                     temp9 = w17;
                end else if (w17[14:10] == w18[14:10] && {1'b1,w17[9:0]} > {1'b1,w18[9:0]}) begin
                     temp9 = w17;
                end else begin
                     temp9 = w18;
                end
                if ( w19[14:10] > w20[14:10] ) begin
                     temp10 = w19;
                end else if (w19[14:10] == w20[14:10] && {1'b1,w19[9:0]} > {1'b1,w20[9:0]}) begin
                     temp10 = w19;
                end else begin
                     temp10 = w20;
                end
                if ( w21[14:10] > w22[14:10] ) begin
                     temp11 = w21;
                end else if (w21[14:10] == w22[14:10] && {1'b1,w21[9:0]} > {1'b1,w22[9:0]}) begin
                      temp11 = w21;
                end else begin
                     temp11 = w22;
                end
                if ( w23[14:10] > w24[14:10] ) begin
                     temp12 = w23;
                end else if (w23[14:10] == w24[14:10] && {1'b1,w23[9:0]} > {1'b1,w24[9:0]}) begin
                     temp12 = w23;
                end else begin
                     temp12 = w24;
                end
                if ( temp1[14:10] > temp2[14:10] ) begin
                     MAX1 = temp1;
                end else if (temp1[14:10] == temp2[14:10] && {1'b1,temp1[9:0]} > {1'b1,temp2[9:0]}) begin
                     MAX1 = temp1;
                end else begin
                     MAX1 = temp2;
                end
                if ( temp3[14:10] > temp4[14:10]) begin
                     MAX2 = temp3;
                end else if (temp3[14:10] == temp4[14:10] && {1'b1,temp3[9:0]} > {1'b1,temp4[9:0]}) begin
                     MAX2 = temp3;
                end else begin
                     MAX2 = temp4;
                end
                if ( temp5[14:10] > temp6[14:10] ) begin
                     MAX3 = temp5;
                end else if (temp5[14:10] == temp6[14:10] && {1'b1,temp5[9:0]} > {1'b1,temp6[9:0]}) begin
                     MAX3 = temp5;
                end else begin
                     MAX3 = temp6;
                end
                if ( temp7[14:10] > temp8[14:10] ) begin
                     MAX4 = temp7;
                end else if (temp7[14:10] == temp8[14:10] && {1'b1,temp7[9:0]} > {1'b1,temp8[9:0]}) begin
                     MAX4 = temp7;
                end else begin
                     MAX4 = temp8;
                end
                if ( temp9[14:10] > temp10[14:10]) begin
                     MAX5 = temp9;
                end else if (temp9[14:10] == temp10[14:10] && {1'b1,temp9[9:0]} > {1'b1,temp10[9:0]}) begin
                     MAX5 = temp9;
                end else begin
                     MAX5 = temp10;
                end
                if ( temp11[14:10] > temp12[14:10]) begin
                     MAX6 = temp11;
                end else if (temp11[14:10] == temp12[14:10] && {1'b1,temp11[9:0]} > {1'b1,temp12[9:0]}) begin
                     MAX6 = temp11;
                end else begin
                     MAX6 = temp12;
                end
                if ( MAX1[14:10] > MAX2[14:10] ) begin
                     result1 = MAX1;
                end else if (MAX1[14:10] == MAX2[14:10] && {1'b1,MAX1[9:0]} > {1'b1,MAX2[9:0]}) begin
                     result1 = MAX1;
                end else begin
                     result1 = MAX2;
                end
                if ( MAX3[14:10] > MAX4[14:10] ) begin
                     result2 = MAX3;
                end else if (MAX3[14:10] == MAX4[14:10] && {1'b1,MAX3[9:0]} > {1'b1,MAX4[9:0]}) begin
                     result2 = MAX3;
                end else begin
                     result2 = MAX4;
                end
                if ( MAX5[14:10] > MAX6[14:10]) begin
                     result3 = MAX5;
                end else if (MAX5[14:10] == MAX6[14:10] && {1'b1,MAX5[9:0]} > {1'b1,MAX6[9:0]}) begin
                     result3 = MAX5;
                end else begin
                     result3 = MAX6;
                end
                if ( result1[14:10] > result2[14:10] ) begin
                     result4 = result1;
                end else if (result1[14:10] == result2[14:10] && {1'b1,result1[9:0]} > {1'b1,result2[9:0]}) begin
                     result4 = result1;
                end else begin
                     result4 = result2;
                end
                if ( result3[14:10] > w25[14:10]) begin
                     result5 = result3;
                end else if (result3[14:10] == w25[14:10] && {1'b1,result3[9:0]} > {1'b1,w25[9:0]}) begin
                    result5 = result3;
                end else begin
                     result5 = w25;
                end
                if ( result4[14:10] > result5[14:10] ) begin
                     result_max = result4;
                end else if (result4[14:10] == result5[14:10] && {1'b1,result4[9:0]} > {1'b1,result5[9:0]}) begin
                     result_max = result4;
                 end else begin
                     result_max = result5;
                end
        end
    end   
   
        
endmodule
