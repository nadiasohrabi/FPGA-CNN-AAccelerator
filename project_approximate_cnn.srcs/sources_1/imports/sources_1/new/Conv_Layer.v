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


module Conv_Layer#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5, //size of the filter
parameter K = 4,    //Number of filter
parameter D = 1,   //Channel input
parameter I = 1'd0, //Zero padding and input
parameter Z = 1'd1 //Padding zero 

    )
(
      
input clk,
input reset,
input start,
input [10:0] mask,
input [DATA_WIDTH-1:0] pixel,  
output reg [9:0] addr = 10'd0,
output [DATA_WIDTH-1:0] conv1_output,
output done,
output ws
);

//================================== regs
 
reg [1:0] filter = 2'd0; //Filter number
reg state = 0;
reg [DATA_WIDTH-1:0] in_pixel;

//==================================== wires
    
wire count_done;    //1 if the whole image is done
wire [4:0] count1, count2;

//================================= shiftreg 
 
wire [DATA_WIDTH-1:0] o1_pixel,o2_pixel,o3_pixel,o4_pixel,o5_pixel,o6_pixel,o7_pixel,o8_pixel,o9_pixel,o10_pixel,o11_pixel,o12_pixel,o13_pixel,o14_pixel,o15_pixel,o16_pixel,o17_pixel,o18_pixel,
o19_pixel,o20_pixel,o21_pixel,o22_pixel,o23_pixel,o24_pixel,o25_pixel; 
    

Counter counter( .clk(clk), .start(start), .reset(reset), .count1(count1), .count2(count2), .done(count_done));

Counter_ws write_strobe( .clk(clk), .start(start), .reset(reset), .ws(ws), .done(done) );
      
ShiftReg shiftreg(.x(in_pixel),.count1(count1), .clk(clk), .o1(o1_pixel), .o2(o2_pixel), .o3(o3_pixel), .o4(o4_pixel), .o5(o5_pixel), .o6(o6_pixel), .o7(o7_pixel), .o8(o8_pixel),
.o9(o9_pixel), .o10(o10_pixel), .o11(o11_pixel), .o12(o12_pixel), .o13(o13_pixel), .o14(o14_pixel), .o15(o15_pixel), .o16(o16_pixel),
.o17(o17_pixel), .o18(o18_pixel), .o19(o19_pixel), .o20(o20_pixel), .o21(o21_pixel), .o22(o22_pixel), .o23(o23_pixel), .o24(o24_pixel), .o25(o25_pixel)); 

AdderTree addertree(.clk(clk), .enable(start),.mask(mask),.w1(o1_pixel), .w2(o2_pixel), .w3(o3_pixel), .w4(o4_pixel),
.w5(o5_pixel), .w6(o6_pixel), .w7(o7_pixel), .w8(o8_pixel), .w9(o9_pixel), .w10(o10_pixel), .w11(o11_pixel), .w12(o12_pixel), .w13(o13_pixel), 
.w14(o14_pixel), .w15(o15_pixel), .w16(o16_pixel), .w17(o17_pixel),.w18(o18_pixel),.w19(o19_pixel),.w20(o20_pixel),.w21(o21_pixel),.w22(o22_pixel),.w23(o23_pixel),.w24(o24_pixel),.w25(o25_pixel), .result(conv1_output), .filter(filter) );


always@( posedge clk )
    begin
        if ( reset || ~start )
        begin
            state = I;
            addr = 10'd0;
        end else 
           begin
           
              case( state )
              I:
                begin
                   if ( (count1 == ImgInW - 2 ) && (count2 == ImgInH - 2) )
                      begin
                          state = Z;
                          addr = addr + 1;
                      end
                      else begin 
                      
                      in_pixel = pixel;
                      addr = addr + 1;
                      
                     end
                 end
                 Z:
                 begin
                 if ( (count1 == ImgInW - 1 )  && (count2 == ImgInH - 1) )
                 begin
                    if ( filter == 2'd3 ) //convolute the image 4 times
                        begin
                            filter = 2'd0;
                            addr = 10'd0;//Should switch to the new image
                            end
                            else
                            begin
                               filter = filter + 1; 
                               addr = 10'd0;
                               
                             end
                             end
                             else
                             begin
                                in_pixel = pixel;
                                addr = addr + 1;
                              end
                              end
                        endcase
                   end
              end
             
endmodule



