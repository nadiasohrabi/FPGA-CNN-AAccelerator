`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2023 08:26:22 PM
// Design Name: 
// Module Name: CC_CMA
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


module CC_CMA(

input [10:0] x,
input [10:0] y,
input [10:0] mask,
input M,
output [10:0] sum,
output [10:0] sub,
output cout,
output borrow
    );
    
wire c1,c2,c3,c4,c5,c6,c7,c8,c9,c10;
wire b1,b2,b3,b4,b5,b6,b7,b8,b9,b10;
reg [10:0] a,b,c,d;
//wire cout;

/*CC_CMA_ADDER bit0(.M(M),.x(a[0]),.y(b[0]),.cin(0),.mask(mask[0]),.cout(c1),.s(sum[0]));
CC_CMA_ADDER bit1(.M(M),.x(a[1]),.y(b[1]),.cin(c1),.mask(mask[1]),.cout(c2),.s(sum[1]));
CC_CMA_ADDER bit2(.M(M),.x(a[2]),.y(b[2]),.cin(c2),.mask(mask[2]),.cout(c3),.s(sum[2]));
CC_CMA_ADDER bit3(.M(M),.x(a[3]),.y(b[3]),.cin(c3),.mask(mask[3]),.cout(c4),.s(sum[3]));
CC_CMA_ADDER bit4(.M(M),.x(a[4]),.y(b[4]),.cin(c4),.mask(mask[4]),.cout(c5),.s(sum[4]));
CC_CMA_ADDER bit5(.M(M),.x(a[5]),.y(b[5]),.cin(c5),.mask(mask[5]),.cout(c6),.s(sum[5]));
CC_CMA_ADDER bit6(.M(M),.x(a[6]),.y(b[6]),.cin(c6),.mask(mask[6]),.cout(c7),.s(sum[6]));
CC_CMA_ADDER bit7(.M(M),.x(a[7]),.y(b[7]),.cin(c7),.mask(mask[7]),.cout(c8),.s(sum[7]));
CC_CMA_ADDER bit8(.M(M),.x(a[8]),.y(b[8]),.cin(c8),.mask(mask[8]),.cout(c9),.s(sum[8]));
CC_CMA_ADDER bit9(.M(M),.x(a[9]),.y(b[9]),.cin(c9),.mask(mask[9]),.cout(c10),.s(sum[9]));
CC_CMA_ADDER bit10(.M(M),.x(a[10]),.y(b[10]),.cin(c10),.mask(mask[10]),.cout(cout),.s(sum[10]));*/

CC_CMA_ADDER bit0(.x(a[0]),.y(b[0]),.cin(0),.mask(mask[0]),.cout(c1),.s(sum[0]));
CC_CMA_ADDER bit1(.x(a[1]),.y(b[1]),.cin(c1),.mask(mask[1]),.cout(c2),.s(sum[1]));
CC_CMA_ADDER bit2(.x(a[2]),.y(b[2]),.cin(c2),.mask(mask[2]),.cout(c3),.s(sum[2]));
CC_CMA_ADDER bit3(.x(a[3]),.y(b[3]),.cin(c3),.mask(mask[3]),.cout(c4),.s(sum[3]));
CC_CMA_ADDER bit4(.x(a[4]),.y(b[4]),.cin(c4),.mask(mask[4]),.cout(c5),.s(sum[4]));
CC_CMA_ADDER bit5(.x(a[5]),.y(b[5]),.cin(c5),.mask(mask[5]),.cout(c6),.s(sum[5]));
CC_CMA_ADDER bit6(.x(a[6]),.y(b[6]),.cin(c6),.mask(mask[6]),.cout(c7),.s(sum[6]));
CC_CMA_ADDER bit7(.x(a[7]),.y(b[7]),.cin(c7),.mask(mask[7]),.cout(c8),.s(sum[7]));
CC_CMA_ADDER bit8(.x(a[8]),.y(b[8]),.cin(c8),.mask(mask[8]),.cout(c9),.s(sum[8]));
CC_CMA_ADDER bit9(.x(a[9]),.y(b[9]),.cin(c9),.mask(mask[9]),.cout(c10),.s(sum[9]));
CC_CMA_ADDER bit10(.x(a[10]),.y(b[10]),.cin(c10),.mask(mask[10]),.cout(cout),.s(sum[10]));


CC_CMA_SUB bit_0(.x(c[0]),.y(d[0]),.cin(0),.mask(mask[0]),.cout(b1),.s(sub[0]));
CC_CMA_SUB bit_1(.x(c[1]),.y(d[1]),.cin(b1),.mask(mask[1]),.cout(b2),.s(sub[1]));
CC_CMA_SUB bit_2(.x(c[2]),.y(d[2]),.cin(b2),.mask(mask[2]),.cout(b3),.s(sub[2]));
CC_CMA_SUB bit_3(.x(c[3]),.y(d[3]),.cin(b3),.mask(mask[3]),.cout(b4),.s(sub[3]));
CC_CMA_SUB bit_4(.x(c[4]),.y(d[4]),.cin(b4),.mask(mask[4]),.cout(b5),.s(sub[4]));
CC_CMA_SUB bit_5(.x(c[5]),.y(d[5]),.cin(b5),.mask(mask[5]),.cout(b6),.s(sub[5]));
CC_CMA_SUB bit_6(.x(c[6]),.y(d[6]),.cin(b6),.mask(mask[6]),.cout(b7),.s(sub[6]));
CC_CMA_SUB bit_7(.x(c[7]),.y(d[7]),.cin(b7),.mask(mask[7]),.cout(b8),.s(sub[7]));
CC_CMA_SUB bit_8(.x(c[8]),.y(d[8]),.cin(b8),.mask(mask[8]),.cout(b9),.s(sub[8]));
CC_CMA_SUB bit_9(.x(c[9]),.y(d[9]),.cin(b9),.mask(mask[9]),.cout(b10),.s(sub[9]));
CC_CMA_SUB bit_10(.x(c[10]),.y(d[10]),.cin(b10),.mask(mask[10]),.cout(borrow),.s(sub[10]));

/*always @(sum[10] or cout or x or y ) begin
 cout_final = cout;
 if ( M == 1 ) begin
 v =(~sum[10] & cout ) | (sum[10] & ~cout);
 if ( v == 1 ) cout_final = 0;
 else cout_final = 1;
 end
end
*/

always @(x or y or mask or M) begin

    if ( M == 0 ) begin
        a = x;
        b = y;
    end else begin
        c = x;
        d = y;
    end
end


endmodule
