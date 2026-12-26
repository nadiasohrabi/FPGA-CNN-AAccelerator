
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/17/2023 10:39:53 PM
// Design Name: 
// Module Name: Conv_Layer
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


module MAXPOOL1#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5,    //size of the filter
parameter K = 4,    //Number of filter
parameter D = 4,
parameter Stride = 2

    )
(
      
input clk,
input reset,
input start,
input [DATA_WIDTH-1:0] pooling_input,
output reg [7:0] addr,
output [DATA_WIDTH-1:0] pooling_output_1,pooling_output_2,pooling_output_3,pooling_output_4,
output reg done_pooling
);

//================================== regs
 
reg [DATA_WIDTH-1:0] RAM [D-1:0][ImgInH-1:0][ImgInW-1:0];
integer i = 0;
integer j = 0;
integer k = 0;
integer a,b,d;
reg ready;
integer count;


//==================================== wires
    


MAX max_number_1(.clk(clk), .enable(start), .w1(RAM[0][a][b]), .w2(RAM[0][a][b+1]), .w3(RAM[0][a][b+2]), .w4(RAM[0][a][b+3]), .w5(RAM[0][a][b+4]), .w6(RAM[0][a+1][b]), .w7(RAM[0][a+1][b+1]), .w8(RAM[0][a+1][b+2]),
.w9(RAM[0][a+1][b+3]), .w10(RAM[0][a+1][b+4]), .w11(RAM[0][a+2][b]), .w12(RAM[0][a+2][b+1]), .w13(RAM[0][a+2][b+2]), .w14(RAM[0][a+2][b+3]), .w15(RAM[0][a+2][b+4]), .w16(RAM[0][a+3][b]),
.w17(RAM[0][a+3][b+1]), .w18(RAM[0][a+3][b+2]), .w19(RAM[0][a+3][b+3]), .w20(RAM[0][a+3][b+4]), .w21(RAM[0][a+4][b]), .w22(RAM[0][a+4][b+1]), .w23(RAM[0][a+4][b+2]), .w24(RAM[0][a+4][b+3]), .w25(RAM[0][a+4][b+4]), .result_max(pooling_output_1)); 

MAX max_number_2(.clk(clk), .enable(start), .w1(RAM[1][a][b]), .w2(RAM[1][a][b+1]), .w3(RAM[1][a][b+2]), .w4(RAM[1][a][b+3]), .w5(RAM[1][a][b+4]), .w6(RAM[1][a+1][b]), .w7(RAM[1][a+1][b+1]), .w8(RAM[1][a+1][b+2]),
.w9(RAM[1][a+1][b+3]), .w10(RAM[1][a+1][b+4]), .w11(RAM[1][a+2][b]), .w12(RAM[1][a+2][b+1]), .w13(RAM[1][a+2][b+2]), .w14(RAM[1][a+2][b+3]), .w15(RAM[1][a+2][b+4]), .w16(RAM[1][a+3][b]),
.w17(RAM[1][a+3][b+1]), .w18(RAM[1][a+3][b+2]), .w19(RAM[1][a+3][b+3]), .w20(RAM[1][a+3][b+4]), .w21(RAM[1][a+4][b]), .w22(RAM[1][a+4][b+1]), .w23(RAM[1][a+4][b+2]), .w24(RAM[1][a+4][b+3]), .w25(RAM[1][a+4][b+4]), .result_max(pooling_output_2)); 

MAX max_number_3(.clk(clk), .enable(start), .w1(RAM[2][a][b]), .w2(RAM[2][a][b+1]), .w3(RAM[2][a][b+2]), .w4(RAM[2][a][b+3]), .w5(RAM[2][a][b+4]), .w6(RAM[2][a+1][b]), .w7(RAM[2][a+1][b+1]), .w8(RAM[2][a+1][b+2]),
.w9(RAM[2][a+1][b+3]), .w10(RAM[2][a+1][b+4]), .w11(RAM[2][a+2][b]), .w12(RAM[2][a+2][b+1]), .w13(RAM[2][a+2][b+2]), .w14(RAM[2][a+2][b+3]), .w15(RAM[2][a+2][b+4]), .w16(RAM[2][a+3][b]),
.w17(RAM[2][a+3][b+1]), .w18(RAM[2][a+3][b+2]), .w19(RAM[2][a+3][b+3]), .w20(RAM[2][a+3][b+4]), .w21(RAM[2][a+4][b]), .w22(RAM[2][a+4][b+1]), .w23(RAM[2][a+4][b+2]), .w24(RAM[2][a+4][b+3]), .w25(RAM[2][a+4][b+4]), .result_max(pooling_output_3)); 

MAX max_number_4(.clk(clk), .enable(start), .w1(RAM[3][a][b]), .w2(RAM[3][a][b+1]), .w3(RAM[3][a][b+2]), .w4(RAM[3][a][b+3]), .w5(RAM[3][a][b+4]), .w6(RAM[3][a+1][b]), .w7(RAM[3][a+1][b+1]), .w8(RAM[3][a+1][b+2]),
.w9(RAM[3][a+1][b+3]), .w10(RAM[3][a+1][b+4]), .w11(RAM[3][a+2][b]), .w12(RAM[3][a+2][b+1]), .w13(RAM[3][a+2][b+2]), .w14(RAM[3][a+2][b+3]), .w15(RAM[3][a+2][b+4]), .w16(RAM[3][a+3][b]),
.w17(RAM[3][a+3][b+1]), .w18(RAM[3][a+3][b+2]), .w19(RAM[3][a+3][b+3]), .w20(RAM[3][a+3][b+4]), .w21(RAM[3][a+4][b]), .w22(RAM[3][a+4][b+1]), .w23(RAM[3][a+4][b+2]), .w24(RAM[3][a+4][b+3]), .w25(RAM[3][a+4][b+4]), .result_max(pooling_output_4)); 


always @(posedge clk) begin
if (reset) begin
    i = 0;
    j = 0;
    k = 0;
    count = 0;
end
else if (start) begin
count = count + 1;
if ( k == 0 ) begin
   if ( i <= ImgInH - 1 ) begin 
       if ( j <= ImgInW - 1 ) begin 
          RAM[k][i][j] = pooling_input;
            j = j + 1;
            if ( j == ImgInW ) begin
               i = i + 1;
               j = 0;
                if (i == ImgInH) begin
                  i = 0;
                  j = 0;
                  k = k + 1;
                end 
            end
        end 
    end
end else if (count > (ImgInW * ImgInW) + 1 && k == 1) begin
           if ( i <= ImgInH - 1 ) begin 
               if ( j <= ImgInW -1  ) begin 
                  RAM[k][i][j] = pooling_input;
                    j = j + 1;
                    if ( j == ImgInW   ) begin
                       i = i + 1;
                       j = 0;
                        if (i == ImgInH ) begin
                          i = 0;
                          j = 0;
                          k = k + 1;
                        end 
                    end
                end 
            end
       end else if (count > k*((ImgInW * ImgInW)+1) && k == 2) begin
       if ( i <= ImgInH - 1 ) begin 
           if ( j <= ImgInW -1  ) begin 
              RAM[k][i][j] = pooling_input;
                j = j + 1;
                if ( j == ImgInW   ) begin
                   i = i + 1;
                   j = 0;
                    if (i == ImgInH ) begin
                      i = 0;
                      j = 0;
                      k = k + 1;
                    end 
                end
            end 
        end
   end else if (count >= (k*((ImgInW * ImgInW)+1))+1 && k == D-1) begin
               if ( i <= ImgInH - 1 ) begin 
                   if ( j <= ImgInW -1  ) begin 
                      RAM[k][i][j] = pooling_input;
                        j = j + 1;
                        if ( j == ImgInW   ) begin
                           i = i + 1;
                           j = 0;
                            if (i == ImgInH ) begin
                              i = 0;
                              j = 0;
                              k = k + 1;
                            end 
                        end
                    end 
                end
           end  
if ( i == 0 && j == 0 && k == D) begin
   ready = 1;
   j = j + 1;
   a = 0;
   b = 0;
   d = 0;
end else if (ready) begin
    if (count > 3140 && addr < (ImgInH*ImgInW)-1 ) addr = addr + 1;
       else addr = 0;
        if ( d < D  ) begin
           if ( a < ImgInH - F  ) begin 
              if ( b < ImgInW - F  ) begin 
              b = b + Stride;
              done_pooling = 1;
              
              if ( b == ImgInW - F + 1 && a != ImgInH - F + 1 ) begin
              a = a + Stride;
              b = 0;
              if (a == ImgInH - F + 1) begin
              a = 0;
              b = 0;
              d = d + 1;
              end 
            end
          end 
      end
   end
 
if ( d == D) begin
    a = ImgInH - F - 1;
    b = ImgInW - F - 1;
    d = d;
end
    end
         end
              end
             
endmodule



