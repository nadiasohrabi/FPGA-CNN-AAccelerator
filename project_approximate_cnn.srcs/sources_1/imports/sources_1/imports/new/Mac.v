`timescale 1ns / 1ps

module AdderTree#(
parameter DATA_WIDTH = 16,
parameter F = 5,   // SIZE OF FILTER
parameter K = 4  //Number of filter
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
input [10:0] mask,
input clk,
input enable,
input [1:0] filter,
output [DATA_WIDTH-1:0] result
);
 
wire [DATA_WIDTH-1:0] a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16,a17, a18, a19, a20, a21, a22, a23, a24, a25;
reg [DATA_WIDTH-1:0] z1, z2, z3, z4, z5, z6, z7, z8, z9, z10, z11, z12, z13, z14, z15, z16, z17, z18, z19, z20, z21, z22, z23, z24, z25;
wire [DATA_WIDTH-1:0] s1, s2, s3, s4, s5, s6, s7, s8,s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24;                                         
wire [(F*F*DATA_WIDTH)-1:0] weights;
    
WeightsRAM_Conv1 weightRAM_Conv1( .clk(clk), .enable(enable), .addr(filter), .weights(weights) );

always @(posedge clk)begin

    z25 = weights [15:0];
    z24 = weights [31:16];
    z23 = weights [47:32];
    z22 = weights [63:48];
    z21 = weights [79:64];
    z20 = weights [95:80];
    z19 = weights [111:96];
    z18 = weights [127:112];
    z17 = weights [143:128]; 
    z16 = weights [159:144];
    z15 = weights [175:160];
    z14 = weights [191:176];
    z13 = weights [207:192];
    z12 = weights [223:208];
    z11 = weights [239:224];
    z10 = weights [255:240];
    z9  = weights [271:256];
    z8  = weights [287:272];
    z7  = weights [303:288];
    z6  = weights [319:304];
    z5  = weights [335:320];
    z4  = weights [351:336];
    z3  = weights [367:352];
    z2  = weights [383:368];
    z1  = weights [399:384];
    
    end
    
   
   floatMult mult1 (.floatA(z1), .floatB(w1) , .product(a1));
   floatMult mult2 (.floatA(z2), .floatB(w2) , .product(a2));
   floatMult mult3 (.floatA(z3), .floatB(w3) , .product(a3));
   floatMult mult4 (.floatA(z4), .floatB(w4) , .product(a4));
   floatMult mult5 (.floatA(z5), .floatB(w5) , .product(a5));
   floatMult mult6 (.floatA(z6), .floatB(w6) , .product(a6));
   floatMult mult7 (.floatA(z7), .floatB(w7) , .product(a7));
   floatMult mult8 (.floatA(z8), .floatB(w8) , .product(a8));
   floatMult mult9 (.floatA(z9), .floatB(w9) , .product(a9));
   floatMult mult10 (.floatA(z10), .floatB(w10) , .product(a10));
   floatMult mult11 (.floatA(z11), .floatB(w11) , .product(a11));
   floatMult mult12 (.floatA(z12), .floatB(w12) , .product(a12));
   floatMult mult13 (.floatA(z13), .floatB(w13) , .product(a13));
   floatMult mult14 (.floatA(z14), .floatB(w14) , .product(a14));
   floatMult mult15 (.floatA(z15), .floatB(w15) , .product(a15));
   floatMult mult16 (.floatA(z16), .floatB(w16) , .product(a16));
   floatMult mult17 (.floatA(z17), .floatB(w17) , .product(a17));
   floatMult mult18 (.floatA(z18), .floatB(w18) , .product(a18));
   floatMult mult19 (.floatA(z19), .floatB(w19) , .product(a19));
   floatMult mult20 (.floatA(z20), .floatB(w20) , .product(a20));
   floatMult mult21 (.floatA(z21), .floatB(w21) , .product(a21));
   floatMult mult22 (.floatA(z22), .floatB(w22) , .product(a22));
   floatMult mult23 (.floatA(z23), .floatB(w23) , .product(a23));
   floatMult mult24 (.floatA(z24), .floatB(w24) , .product(a24));
   floatMult mult25 (.floatA(z25), .floatB(w25) , .product(a25));
   
   
   
   floatAdd Add1 (.mask(mask), .floatA(a1), .floatB(a2) , .sum(s1));
      floatAdd Add2 (.mask(mask), .floatA(a3), .floatB(a4) , .sum(s2));
      floatAdd Add3 (.mask(mask), .floatA(a5), .floatB(a6) , .sum(s3));
      floatAdd Add4 (.mask(mask), .floatA(a7), .floatB(a8) , .sum(s4));
      floatAdd Add5 (.mask(mask), .floatA(a9), .floatB(a10) , .sum(s5));
      floatAdd Add6 (.mask(mask), .floatA(a11), .floatB(a12) , .sum(s6));
      floatAdd Add7 (.mask(mask), .floatA(a13), .floatB(a14) , .sum(s7));
      floatAdd Add8 (.mask(mask), .floatA(a15), .floatB(a16) , .sum(s8));
      floatAdd Add9 (.mask(mask), .floatA(a17), .floatB(a18) , .sum(s9));
      floatAdd Add10 (.mask(mask), .floatA(a19), .floatB(a20) , .sum(s10));
      floatAdd Add11 (.mask(mask), .floatA(a21), .floatB(a22) , .sum(s11));
      floatAdd Add12 (.mask(mask), .floatA(a23), .floatB(a24) , .sum(s12));
      floatAdd Add13 (.mask(mask), .floatA(a25), .floatB(0) , .sum(s13));
      floatAdd Add14 (.mask(mask), .floatA(s1), .floatB(s2) , .sum(s14));
      floatAdd Add15 (.mask(mask), .floatA(s3), .floatB(s4) , .sum(s15));
      floatAdd Add16 (.mask(mask), .floatA(s5), .floatB(s6) , .sum(s16));
      floatAdd Add17 (.mask(mask), .floatA(s7), .floatB(s8) , .sum(s17));
      floatAdd Add18 (.mask(mask), .floatA(s9), .floatB(s10) , .sum(s18));
      floatAdd Add19 (.mask(mask), .floatA(s11), .floatB(s12) , .sum(s19));
      floatAdd Add20 (.mask(mask), .floatA(s13), .floatB(s14) , .sum(s20));
      floatAdd Add21 (.mask(mask), .floatA(s15), .floatB(s16) , .sum(s21));
      floatAdd Add22 (.mask(mask), .floatA(s17), .floatB(s18) , .sum(s22));
      floatAdd Add23 (.mask(mask), .floatA(s19), .floatB(s20) , .sum(s23));
      floatAdd Add24 (.mask(mask), .floatA(s21), .floatB(s22) , .sum(s24));
      floatAdd Add25 (.mask(mask), .floatA(s23), .floatB(s24) , .sum(result));
   

endmodule
