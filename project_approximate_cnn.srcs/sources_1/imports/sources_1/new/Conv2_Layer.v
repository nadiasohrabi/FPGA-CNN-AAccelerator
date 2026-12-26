`timescale 1ns / 1ps

module Conv2_Layer#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 12,
parameter ImgInH = 12,
parameter D = 4,
parameter Stride = 1,
parameter F = 5,    //size of the filter
parameter K = 8,    //Number of filter
parameter P = 4,    // padding
parameter I = 1'd0, //Zero padding and input
parameter Z = 1'd1 //Padding zero for the last line

    )(
    
    input [DATA_WIDTH-1:0] input_1, input_2, input_3, input_4,    
    input clk,
    input enable,
    input reset,
    input [10:0] mask,
    output conv2_done,
    output reg [K-1:0] addr,
    output [DATA_WIDTH-1:0] conv2_output, // must be converted to 34 bits after adding two duplicates of the conv
    output write_strobe
    );
    
//reg state = 1'b0; //Zero padding state if 0, image input state if 1

//shift reg 

/*wire [DATA_WIDTH-1:0] o1_1_pixel,o1_2_pixel,o1_3_pixel,o1_4_pixel,o1_5_pixel,o1_6_pixel,o1_7_pixel,o1_8_pixel,o1_9_pixel,o1_10_pixel,o1_11_pixel,o1_12_pixel,o1_13_pixel,o1_14_pixel,o1_15_pixel,o1_16_pixel,o1_17_pixel,o1_18_pixel,
    o1_19_pixel,o1_20_pixel,o1_21_pixel,o1_22_pixel,o1_23_pixel,o1_24_pixel,o1_25_pixel;
wire [DATA_WIDTH-1:0] o2_1_pixel,o2_2_pixel,o2_3_pixel,o2_4_pixel,o2_5_pixel,o2_6_pixel,o2_7_pixel,o2_8_pixel,o2_9_pixel,o2_10_pixel,o2_11_pixel,o2_12_pixel,o2_13_pixel,o2_14_pixel,o2_15_pixel,o2_16_pixel,o2_17_pixel,o2_18_pixel,
    o2_19_pixel,o2_20_pixel,o2_21_pixel,o2_22_pixel,o2_23_pixel,o2_24_pixel,o2_25_pixel;
wire [DATA_WIDTH-1:0] o3_1_pixel,o3_2_pixel,o3_3_pixel,o3_4_pixel,o3_5_pixel,o3_6_pixel,o3_7_pixel,o3_8_pixel,o3_9_pixel,o3_10_pixel,o3_11_pixel,o3_12_pixel,o3_13_pixel,o3_14_pixel,o3_15_pixel,o3_16_pixel,o3_17_pixel,o3_18_pixel,
    o3_19_pixel,o3_20_pixel,o3_21_pixel,o3_22_pixel,o3_23_pixel,o3_24_pixel,o3_25_pixel;
wire [DATA_WIDTH-1:0] o4_1_pixel,o4_2_pixel,o4_3_pixel,o4_4_pixel,o4_5_pixel,o4_6_pixel,o4_7_pixel,o4_8_pixel,o4_9_pixel,o4_10_pixel,o4_11_pixel,o4_12_pixel,o4_13_pixel,o4_14_pixel,o4_15_pixel,o4_16_pixel,o4_17_pixel,o4_18_pixel,
    o4_19_pixel,o4_20_pixel,o4_21_pixel,o4_22_pixel,o4_23_pixel,o4_24_pixel,o4_25_pixel;

    
reg [DATA_WIDTH-1:0] in_1 ;
reg [DATA_WIDTH-1:0] in_2 ;
reg [DATA_WIDTH-1:0] in_3 ;
reg [DATA_WIDTH-1:0] in_4 ;*/
    
//adder    

wire [DATA_WIDTH-1:0] a_1_1, a_1_2, a_1_3, a_1_4, a_1_5, a_1_6, a_1_7, a_1_8, a_1_9, a_1_10, a_1_11, a_1_12, a_1_13, a_1_14, a_1_15, a_1_16,a_1_17, a_1_18, a_1_19, a_1_20, a_1_21, a_1_22, a_1_23, a_1_24, a_1_25;
wire [DATA_WIDTH-1:0] a_2_1, a_2_2, a_2_3, a_2_4, a_2_5, a_2_6, a_2_7, a_2_8, a_2_9, a_2_10, a_2_11, a_2_12, a_2_13, a_2_14, a_2_15, a_2_16,a_2_17, a_2_18, a_2_19, a_2_20, a_2_21, a_2_22, a_2_23, a_2_24, a_2_25;
wire [DATA_WIDTH-1:0] a_3_1, a_3_2, a_3_3, a_3_4, a_3_5, a_3_6, a_3_7, a_3_8, a_3_9, a_3_10, a_3_11, a_3_12, a_3_13, a_3_14, a_3_15, a_3_16,a_3_17, a_3_18, a_3_19, a_3_20, a_3_21, a_3_22, a_3_23, a_3_24, a_3_25;
wire [DATA_WIDTH-1:0] a_4_1, a_4_2, a_4_3, a_4_4, a_4_5, a_4_6, a_4_7, a_4_8, a_4_9, a_4_10, a_4_11, a_4_12, a_4_13, a_4_14, a_4_15, a_4_16,a_4_17, a_4_18, a_4_19, a_4_20, a_4_21, a_4_22, a_4_23, a_4_24, a_4_25;
wire [DATA_WIDTH-1:0] z_1_1, z_1_2, z_1_3, z_1_4, z_1_5, z_1_6, z_1_7, z_1_8, z_1_9, z_1_10, z_1_11, z_1_12, z_1_13, z_1_14, z_1_15, z_1_16, z_1_17, z_1_18, z_1_19, z_1_20, z_1_21, z_1_22, z_1_23, z_1_24, z_1_25;
wire [DATA_WIDTH-1:0] z_2_1, z_2_2, z_2_3, z_2_4, z_2_5, z_2_6, z_2_7, z_2_8, z_2_9, z_2_10, z_2_11, z_2_12, z_2_13, z_2_14, z_2_15, z_2_16, z_2_17, z_2_18, z_2_19, z_2_20, z_2_21, z_2_22, z_2_23, z_2_24, z_2_25;
wire [DATA_WIDTH-1:0] z_3_1, z_3_2, z_3_3, z_3_4, z_3_5, z_3_6, z_3_7, z_3_8, z_3_9, z_3_10, z_3_11, z_3_12, z_3_13, z_3_14, z_3_15, z_3_16, z_3_17, z_3_18, z_3_19, z_3_20, z_3_21, z_3_22, z_3_23, z_3_24, z_3_25;
wire [DATA_WIDTH-1:0] z_4_1, z_4_2, z_4_3, z_4_4, z_4_5, z_4_6, z_4_7, z_4_8, z_4_9, z_4_10, z_4_11, z_4_12, z_4_13, z_4_14, z_4_15, z_4_16, z_4_17, z_4_18, z_4_19, z_4_20, z_4_21, z_4_22, z_4_23, z_4_24, z_4_25;
wire [DATA_WIDTH-1:0] s_1_1, s_1_2, s_1_3, s_1_4, s_1_5, s_1_6, s_1_7, s_1_8,s_1_9, s_1_10, s_1_11, s_1_12, s_1_13, s_1_14, s_1_15, s_1_16, s_1_17, s_1_18, s_1_19, s_1_20, s_1_21, s_1_22, s_1_23;                                         
wire [DATA_WIDTH-1:0] s_2_1, s_2_2, s_2_3, s_2_4, s_2_5, s_2_6, s_2_7, s_2_8,s_2_9, s_2_10, s_2_11, s_2_12, s_2_13, s_2_14, s_2_15, s_2_16, s_2_17, s_2_18, s_2_19, s_2_20, s_2_21, s_2_22, s_2_23;                                         
wire [DATA_WIDTH-1:0] s_3_1, s_3_2, s_3_3, s_3_4, s_3_5, s_3_6, s_3_7, s_3_8,s_3_9, s_3_10, s_3_11, s_3_12, s_3_13, s_3_14, s_3_15, s_3_16, s_3_17, s_3_18, s_3_19, s_3_20, s_3_21, s_3_22, s_3_23;                                         
wire [DATA_WIDTH-1:0] s_4_1, s_4_2, s_4_3, s_4_4, s_4_5, s_4_6, s_4_7, s_4_8,s_4_9, s_4_10, s_4_11, s_4_12, s_4_13, s_4_14, s_4_15, s_4_16, s_4_17, s_4_18, s_4_19, s_4_20, s_4_21, s_4_22, s_4_23;                                         
wire [F*F*DATA_WIDTH-1:0] weights_1,weights_2,weights_3,weights_4;
wire [DATA_WIDTH-1:0] out1_conv2,out2_conv2,out3_conv2,out4_conv2;
wire [DATA_WIDTH-1:0] sum1,sum2;

 //counter
 //wire count_done;    //1 if the whole image is done
 //wire [3:0] count1, count2;
 reg start = 0;
 reg [3:0] filter = 4'b0; 
 reg [3:0] filter_reg = 4'b0; //to delay the filter selection for 1 cycle
 integer e = 0;
 integer d = 0;
 integer i = 0;
 integer j = 0;
 integer a = 0;
 integer b = 0;
 integer m,n,k,l;
 reg ready;
 reg [DATA_WIDTH-1:0] RAM [D-1:0][(ImgInH+P)-1:0][(ImgInW+P)-1:0];
 
    Counter_ws_conv2 write_strobe_conv2( .clk(clk), .start(enable), .reset(reset), .ws(write_strobe), .done(conv2_done) );

    WeightsRAM_Conv2_1 weightRAM1( .clk(clk), .addr(filter_reg), .weights(weights_1), .enable(enable));
    WeightsRAM_Conv2_2 weightRAM2( .clk(clk), .addr(filter_reg), .weights(weights_2), .enable(enable));
    WeightsRAM_Conv2_3 weightRAM3( .clk(clk), .addr(filter_reg), .weights(weights_3), .enable(enable));
    WeightsRAM_Conv2_4 weightRAM4( .clk(clk), .addr(filter_reg), .weights(weights_4), .enable(enable));
    
    
         assign z_1_25 = weights_1 [15:0];
         assign z_1_24 = weights_1 [31:16];
         assign z_1_23 = weights_1 [47:32];
         assign z_1_22 = weights_1 [63:48];
         assign z_1_21 = weights_1 [79:64];
         assign z_1_20 = weights_1 [95:80];
         assign z_1_19 = weights_1 [111:96];
         assign z_1_18 = weights_1 [127:112];
         assign z_1_17 = weights_1 [143:128]; 
         assign z_1_16 = weights_1 [159:144];
         assign z_1_15 = weights_1 [175:160];
         assign z_1_14 = weights_1 [191:176];
         assign z_1_13 = weights_1 [207:192];
         assign z_1_12 = weights_1 [223:208];
         assign z_1_11 = weights_1 [239:224];
         assign z_1_10 = weights_1 [255:240];
         assign z_1_9  = weights_1 [271:256];
         assign z_1_8  = weights_1 [287:272];
         assign z_1_7  = weights_1 [303:288];
         assign z_1_6  = weights_1 [319:304];
         assign z_1_5  = weights_1 [335:320];
         assign z_1_4  = weights_1 [351:336];
         assign z_1_3  = weights_1 [367:352];
         assign z_1_2  = weights_1 [383:368];
         assign z_1_1  = weights_1 [399:384];
         
         assign z_2_25 = weights_2 [15:0];
         assign z_2_24 = weights_2 [31:16];
         assign z_2_23 = weights_2 [47:32];
         assign z_2_22 = weights_2 [63:48];
         assign z_2_21 = weights_2 [79:64];
         assign z_2_20 = weights_2 [95:80];
         assign z_2_19 = weights_2 [111:96];
         assign z_2_18 = weights_2 [127:112];
         assign z_2_17 = weights_2 [143:128]; 
         assign z_2_16 = weights_2 [159:144];
         assign z_2_15 = weights_2 [175:160];
         assign z_2_14 = weights_2 [191:176];
         assign z_2_13 = weights_2 [207:192];
         assign z_2_12 = weights_2 [223:208];
         assign z_2_11 = weights_2 [239:224];
         assign z_2_10 = weights_2 [255:240];
         assign z_2_9  = weights_2 [271:256];
         assign z_2_8  = weights_2 [287:272];
         assign z_2_7  = weights_2 [303:288];
         assign z_2_6  = weights_2 [319:304];
         assign z_2_5  = weights_2 [335:320];
         assign z_2_4  = weights_2 [351:336];
         assign z_2_3  = weights_2 [367:352];
         assign z_2_2  = weights_2 [383:368];
         assign z_2_1  = weights_2 [399:384];
         
         assign z_3_25 = weights_3 [15:0];
         assign z_3_24 = weights_3 [31:16];
         assign z_3_23 = weights_3 [47:32];
         assign z_3_22 = weights_3 [63:48];
         assign z_3_21 = weights_3 [79:64];
         assign z_3_20 = weights_3 [95:80];
         assign z_3_19 = weights_3 [111:96];
         assign z_3_18 = weights_3 [127:112];
         assign z_3_17 = weights_3 [143:128]; 
         assign z_3_16 = weights_3 [159:144];
         assign z_3_15 = weights_3 [175:160];
         assign z_3_14 = weights_3 [191:176];
         assign z_3_13 = weights_3 [207:192];
         assign z_3_12 = weights_3 [223:208];
         assign z_3_11 = weights_3 [239:224];
         assign z_3_10 = weights_3 [255:240];
         assign z_3_9  = weights_3 [271:256];
         assign z_3_8  = weights_3 [287:272];
         assign z_3_7  = weights_3 [303:288];
         assign z_3_6  = weights_3 [319:304];
         assign z_3_5  = weights_3 [335:320];
         assign z_3_4  = weights_3 [351:336];
         assign z_3_3  = weights_3 [367:352];
         assign z_3_2  = weights_3 [383:368];
         assign z_3_1  = weights_3 [399:384];
         
         assign z_4_25 = weights_4 [15:0];
         assign z_4_24 = weights_4 [31:16];
         assign z_4_23 = weights_4 [47:32];
         assign z_4_22 = weights_4 [63:48];
         assign z_4_21 = weights_4 [79:64];
         assign z_4_20 = weights_4 [95:80];
         assign z_4_19 = weights_4 [111:96];
         assign z_4_18 = weights_4 [127:112];
         assign z_4_17 = weights_4 [143:128]; 
         assign z_4_16 = weights_4 [159:144];
         assign z_4_15 = weights_4 [175:160];
         assign z_4_14 = weights_4 [191:176];
         assign z_4_13 = weights_4 [207:192];
         assign z_4_12 = weights_4 [223:208];
         assign z_4_11 = weights_4 [239:224];
         assign z_4_10 = weights_4 [255:240];
         assign z_4_9  = weights_4 [271:256];
         assign z_4_8  = weights_4 [287:272];
         assign z_4_7  = weights_4 [303:288];
         assign z_4_6  = weights_4 [319:304];
         assign z_4_5  = weights_4 [335:320];
         assign z_4_4  = weights_4 [351:336];
         assign z_4_3  = weights_4 [367:352];
         assign z_4_2  = weights_4 [383:368];
         assign z_4_1  = weights_4 [399:384];
    
    always @ ( posedge clk ) filter_reg <= filter;
             
 floatMult mult_1_1 (.floatA(z_1_1), .floatB(RAM[0][a][b]) , .product(a_1_1));
 floatMult mult_1_2 (.floatA(z_1_2), .floatB(RAM[0][a][b+1]) , .product(a_1_2));
 floatMult mult_1_3 (.floatA(z_1_3), .floatB(RAM[0][a][b+2]) , .product(a_1_3));
 floatMult mult_1_4 (.floatA(z_1_4), .floatB(RAM[0][a][b+3]) , .product(a_1_4));
 floatMult mult_1_5 (.floatA(z_1_5), .floatB(RAM[0][a][b+4]) , .product(a_1_5));
 floatMult mult_1_6 (.floatA(z_1_6), .floatB(RAM[0][a+1][b]) , .product(a_1_6));
 floatMult mult_1_7 (.floatA(z_1_7), .floatB(RAM[0][a+1][b+1]) , .product(a_1_7));
 floatMult mult_1_8 (.floatA(z_1_8), .floatB(RAM[0][a+1][b+2]) , .product(a_1_8));
 floatMult mult_1_9 (.floatA(z_1_9), .floatB(RAM[0][a+1][b+3]) , .product(a_1_9));
 floatMult mult_1_10 (.floatA(z_1_10), .floatB(RAM[0][a+1][b+4]) , .product(a_1_10));
 floatMult mult_1_11 (.floatA(z_1_11), .floatB(RAM[0][a+2][b]) , .product(a_1_11));
 floatMult mult_1_12 (.floatA(z_1_12), .floatB(RAM[0][a+2][b+1]) , .product(a_1_12));
 floatMult mult_1_13 (.floatA(z_1_13), .floatB(RAM[0][a+2][b+2]) , .product(a_1_13));
 floatMult mult_1_14 (.floatA(z_1_14), .floatB(RAM[0][a+2][b+3]) , .product(a_1_14));
 floatMult mult_1_15 (.floatA(z_1_15), .floatB(RAM[0][a+2][b+4]) , .product(a_1_15));
 floatMult mult_1_16 (.floatA(z_1_16), .floatB(RAM[0][a+3][b]) , .product(a_1_16));
 floatMult mult_1_17 (.floatA(z_1_17), .floatB(RAM[0][a+3][b+1]) , .product(a_1_17));
 floatMult mult_1_18 (.floatA(z_1_18), .floatB(RAM[0][a+3][b+2]) , .product(a_1_18));
 floatMult mult_1_19 (.floatA(z_1_19), .floatB(RAM[0][a+3][b+3]) , .product(a_1_19));
 floatMult mult_1_20 (.floatA(z_1_20), .floatB(RAM[0][a+3][b+4]) , .product(a_1_20));
 floatMult mult_1_21 (.floatA(z_1_21), .floatB(RAM[0][a+4][b]) , .product(a_1_21));
 floatMult mult_1_22 (.floatA(z_1_22), .floatB(RAM[0][a+4][b+1]) , .product(a_1_22));
 floatMult mult_1_23 (.floatA(z_1_23), .floatB(RAM[0][a+4][b+2]) , .product(a_1_23));
 floatMult mult_1_24 (.floatA(z_1_24), .floatB(RAM[0][a+4][b+3]) , .product(a_1_24));
 floatMult mult_1_25 (.floatA(z_1_25), .floatB(RAM[0][a+4][b+4]) , .product(a_1_25));
 
 floatMult mult_2_1 (.floatA(z_2_1), .floatB(RAM[1][a][b]) , .product(a_2_1));
 floatMult mult_2_2 (.floatA(z_2_2), .floatB(RAM[1][a][b+1]) , .product(a_2_2));
 floatMult mult_2_3 (.floatA(z_2_3), .floatB(RAM[1][a][b+2]) , .product(a_2_3));
 floatMult mult_2_4 (.floatA(z_2_4), .floatB(RAM[1][a][b+3]) , .product(a_2_4));
 floatMult mult_2_5 (.floatA(z_2_5), .floatB(RAM[1][a][b+4]) , .product(a_2_5));
 floatMult mult_2_6 (.floatA(z_2_6), .floatB(RAM[1][a+1][b]) , .product(a_2_6));
 floatMult mult_2_7 (.floatA(z_2_7), .floatB(RAM[1][a+1][b+1]) , .product(a_2_7));
 floatMult mult_2_8 (.floatA(z_2_8), .floatB(RAM[1][a+1][b+2]) , .product(a_2_8));
 floatMult mult_2_9 (.floatA(z_2_9), .floatB(RAM[1][a+1][b+3]) , .product(a_2_9));
 floatMult mult_2_10 (.floatA(z_2_10), .floatB(RAM[1][a+1][b+4]) , .product(a_2_10));
 floatMult mult_2_11 (.floatA(z_2_11), .floatB(RAM[1][a+2][b]) , .product(a_2_11));
 floatMult mult_2_12 (.floatA(z_2_12), .floatB(RAM[1][a+2][b+1]) , .product(a_2_12));
 floatMult mult_2_13 (.floatA(z_2_13), .floatB(RAM[1][a+2][b+2]) , .product(a_2_13));
 floatMult mult_2_14 (.floatA(z_2_14), .floatB(RAM[1][a+2][b+3]) , .product(a_2_14));
 floatMult mult_2_15 (.floatA(z_2_15), .floatB(RAM[1][a+2][b+4]) , .product(a_2_15));
 floatMult mult_2_16 (.floatA(z_2_16), .floatB(RAM[1][a+3][b]) , .product(a_2_16));
 floatMult mult_2_17 (.floatA(z_2_17), .floatB(RAM[1][a+3][b+1]) , .product(a_2_17));
 floatMult mult_2_18 (.floatA(z_2_18), .floatB(RAM[1][a+3][b+2]) , .product(a_2_18));
 floatMult mult_2_19 (.floatA(z_2_19), .floatB(RAM[1][a+3][b+3]) , .product(a_2_19));
 floatMult mult_2_20 (.floatA(z_2_20), .floatB(RAM[1][a+3][b+4]) , .product(a_2_20));
 floatMult mult_2_21 (.floatA(z_2_21), .floatB(RAM[1][a+4][b]) , .product(a_2_21));
 floatMult mult_2_22 (.floatA(z_2_22), .floatB(RAM[1][a+4][b+1]) , .product(a_2_22));
 floatMult mult_2_23 (.floatA(z_2_23), .floatB(RAM[1][a+4][b+2]) , .product(a_2_23));
 floatMult mult_2_24 (.floatA(z_2_24), .floatB(RAM[1][a+4][b+3]) , .product(a_2_24));
 floatMult mult_2_25 (.floatA(z_2_25), .floatB(RAM[1][a+4][b+4]) , .product(a_2_25));
 
 floatMult mult_3_1 (.floatA(z_3_1), .floatB(RAM[2][a][b]) , .product(a_3_1));
 floatMult mult_3_2 (.floatA(z_3_2), .floatB(RAM[2][a][b+1]) , .product(a_3_2));
 floatMult mult_3_3 (.floatA(z_3_3), .floatB(RAM[2][a][b+2]) , .product(a_3_3));
 floatMult mult_3_4 (.floatA(z_3_4), .floatB(RAM[2][a][b+3]) , .product(a_3_4));
 floatMult mult_3_5 (.floatA(z_3_5), .floatB(RAM[2][a][b+4]) , .product(a_3_5));
 floatMult mult_3_6 (.floatA(z_3_6), .floatB(RAM[2][a+1][b]) , .product(a_3_6));
 floatMult mult_3_7 (.floatA(z_3_7), .floatB(RAM[2][a+1][b+1]) , .product(a_3_7));
 floatMult mult_3_8 (.floatA(z_3_8), .floatB(RAM[2][a+1][b+2]) , .product(a_3_8));
 floatMult mult_3_9 (.floatA(z_3_9), .floatB(RAM[2][a+1][b+3]) , .product(a_3_9));
 floatMult mult_3_10 (.floatA(z_3_10), .floatB(RAM[2][a+1][b+4]) , .product(a_3_10));
 floatMult mult_3_11 (.floatA(z_3_11), .floatB(RAM[2][a+2][b]) , .product(a_3_11));
 floatMult mult_3_12 (.floatA(z_3_12), .floatB(RAM[2][a+2][b+1]) , .product(a_3_12));
 floatMult mult_3_13 (.floatA(z_3_13), .floatB(RAM[2][a+2][b+2]) , .product(a_3_13));
 floatMult mult_3_14 (.floatA(z_3_14), .floatB(RAM[2][a+2][b+3]) , .product(a_3_14));
 floatMult mult_3_15 (.floatA(z_3_15), .floatB(RAM[2][a+2][b+4]) , .product(a_3_15));
 floatMult mult_3_16 (.floatA(z_3_16), .floatB(RAM[2][a+3][b]) , .product(a_3_16));
 floatMult mult_3_17 (.floatA(z_3_17), .floatB(RAM[2][a+3][b+1]) , .product(a_3_17));
 floatMult mult_3_18 (.floatA(z_3_18), .floatB(RAM[2][a+3][b+2]) , .product(a_3_18));
 floatMult mult_3_19 (.floatA(z_3_19), .floatB(RAM[2][a+3][b+3]) , .product(a_3_19));
 floatMult mult_3_20 (.floatA(z_3_20), .floatB(RAM[2][a+3][b+4]) , .product(a_3_20));
 floatMult mult_3_21 (.floatA(z_3_21), .floatB(RAM[2][a+4][b]) , .product(a_3_21));
 floatMult mult_3_22 (.floatA(z_3_22), .floatB(RAM[2][a+4][b+1]) , .product(a_3_22));
 floatMult mult_3_23 (.floatA(z_3_23), .floatB(RAM[2][a+4][b+2]) , .product(a_3_23));
 floatMult mult_3_24 (.floatA(z_3_24), .floatB(RAM[2][a+4][b+3]) , .product(a_3_24));
 floatMult mult_3_25 (.floatA(z_3_25), .floatB(RAM[2][a+4][b+4]) , .product(a_3_25)); 
 
 floatMult mult_4_1 (.floatA(z_4_1), .floatB(RAM[3][a][b]) , .product(a_4_1));
 floatMult mult_4_2 (.floatA(z_4_2), .floatB(RAM[3][a][b+1]) , .product(a_4_2));
 floatMult mult_4_3 (.floatA(z_4_3), .floatB(RAM[3][a][b+2]) , .product(a_4_3));
 floatMult mult_4_4 (.floatA(z_4_4), .floatB(RAM[3][a][b+3]) , .product(a_4_4));
 floatMult mult_4_5 (.floatA(z_4_5), .floatB(RAM[3][a][b+4]) , .product(a_4_5));
 floatMult mult_4_6 (.floatA(z_4_6), .floatB(RAM[3][a+1][b]) , .product(a_4_6));
 floatMult mult_4_7 (.floatA(z_4_7), .floatB(RAM[3][a+1][b+1]) , .product(a_4_7));
 floatMult mult_4_8 (.floatA(z_4_8), .floatB(RAM[3][a+1][b+2]) , .product(a_4_8));
 floatMult mult_4_9 (.floatA(z_4_9), .floatB(RAM[3][a+1][b+3]) , .product(a_4_9));
 floatMult mult_4_10 (.floatA(z_4_10), .floatB(RAM[3][a+1][b+4]) , .product(a_4_10));
 floatMult mult_4_11 (.floatA(z_4_11), .floatB(RAM[3][a+2][b]) , .product(a_4_11));
 floatMult mult_4_12 (.floatA(z_4_12), .floatB(RAM[3][a+2][b+1]) , .product(a_4_12));
 floatMult mult_4_13 (.floatA(z_4_13), .floatB(RAM[3][a+2][b+2]) , .product(a_4_13));
 floatMult mult_4_14 (.floatA(z_4_14), .floatB(RAM[3][a+2][b+3]) , .product(a_4_14));
 floatMult mult_4_15 (.floatA(z_4_15), .floatB(RAM[3][a+2][b+4]) , .product(a_4_15));
 floatMult mult_4_16 (.floatA(z_4_16), .floatB(RAM[3][a+3][b]) , .product(a_4_16));
 floatMult mult_4_17 (.floatA(z_4_17), .floatB(RAM[3][a+3][b+1]) , .product(a_4_17));
 floatMult mult_4_18 (.floatA(z_4_18), .floatB(RAM[3][a+3][b+2]) , .product(a_4_18));
 floatMult mult_4_19 (.floatA(z_4_19), .floatB(RAM[3][a+3][b+3]) , .product(a_4_19));
 floatMult mult_4_20 (.floatA(z_4_20), .floatB(RAM[3][a+3][b+4]) , .product(a_4_20));
 floatMult mult_4_21 (.floatA(z_4_21), .floatB(RAM[3][a+4][b]) , .product(a_4_21));
 floatMult mult_4_22 (.floatA(z_4_22), .floatB(RAM[3][a+4][b+1]) , .product(a_4_22));
 floatMult mult_4_23 (.floatA(z_4_23), .floatB(RAM[3][a+4][b+2]) , .product(a_4_23));
 floatMult mult_4_24 (.floatA(z_4_24), .floatB(RAM[3][a+4][b+3]) , .product(a_4_24));
 floatMult mult_4_25 (.floatA(z_4_25), .floatB(RAM[3][a+4][b+4]) , .product(a_4_25));      
 

   floatAdd Add_1_1 (.mask(mask), .floatA(a_1_1), .floatB(a_1_2) , .sum(s_1_1));
    floatAdd Add_1_2 (.mask(mask), .floatA(a_1_3), .floatB(a_1_4) , .sum(s_1_2));
    floatAdd Add_1_3 (.mask(mask), .floatA(a_1_5), .floatB(a_1_6) , .sum(s_1_3));
    floatAdd Add_1_4 (.mask(mask), .floatA(a_1_7), .floatB(a_1_8) , .sum(s_1_4));
    floatAdd Add_1_5 (.mask(mask), .floatA(a_1_9), .floatB(a_1_10) , .sum(s_1_5));
    floatAdd Add_1_6 (.mask(mask), .floatA(a_1_11), .floatB(a_1_12) , .sum(s_1_6));
    floatAdd Add_1_7 (.mask(mask), .floatA(a_1_13), .floatB(a_1_14) , .sum(s_1_7));
    floatAdd Add_1_8 (.mask(mask), .floatA(a_1_15), .floatB(a_1_16) , .sum(s_1_8));
    floatAdd Add_1_9 (.mask(mask), .floatA(a_1_17), .floatB(a_1_18) , .sum(s_1_9));
    floatAdd Add_1_10 (.mask(mask), .floatA(a_1_19), .floatB(a_1_20) , .sum(s_1_10));
    floatAdd Add_1_11 (.mask(mask), .floatA(a_1_21), .floatB(a_1_22) , .sum(s_1_11));
    floatAdd Add_1_12 (.mask(mask), .floatA(a_1_23), .floatB(a_1_24) , .sum(s_1_12));
    floatAdd Add_1_13 (.mask(mask), .floatA(s_1_1), .floatB(s_1_2) , .sum(s_1_13));
    floatAdd Add_1_14 (.mask(mask), .floatA(s_1_3), .floatB(s_1_4) , .sum(s_1_14));
    floatAdd Add_1_15 (.mask(mask), .floatA(s_1_5), .floatB(s_1_6) , .sum(s_1_15));
    floatAdd Add_1_16 (.mask(mask), .floatA(s_1_7), .floatB(s_1_8) , .sum(s_1_16));
    floatAdd Add_1_17 (.mask(mask), .floatA(s_1_9), .floatB(s_1_10) , .sum(s_1_17));
    floatAdd Add_1_18 (.mask(mask), .floatA(s_1_11), .floatB(s_1_12) , .sum(s_1_18));
    floatAdd Add_1_19 (.mask(mask), .floatA(s_1_13), .floatB(s_1_14) , .sum(s_1_19));
    floatAdd Add_1_20 (.mask(mask), .floatA(s_1_15), .floatB(s_1_16) , .sum(s_1_20));
    floatAdd Add_1_21 (.mask(mask), .floatA(s_1_17), .floatB(s_1_18) , .sum(s_1_21));
    floatAdd Add_1_22 (.mask(mask), .floatA(s_1_19), .floatB(s_1_20) , .sum(s_1_22));
    floatAdd Add_1_23 (.mask(mask), .floatA(s_1_21), .floatB(s_1_22) , .sum(s_1_23));
    floatAdd Add_1_24 (.mask(mask), .floatA(s_1_23), .floatB(a_1_25) , .sum(out1_conv2));
    
    
    floatAdd Add_2_1 (.mask(mask), .floatA(a_2_1), .floatB(a_2_2) , .sum(s_2_1));
    floatAdd Add_2_2 (.mask(mask), .floatA(a_2_3), .floatB(a_2_4) , .sum(s_2_2));
    floatAdd Add_2_3 (.mask(mask), .floatA(a_2_5), .floatB(a_2_6) , .sum(s_2_3));
    floatAdd Add_2_4 (.mask(mask), .floatA(a_2_7), .floatB(a_2_8) , .sum(s_2_4));
    floatAdd Add_2_5 (.mask(mask), .floatA(a_2_9), .floatB(a_2_10) , .sum(s_2_5));
    floatAdd Add_2_6 (.mask(mask), .floatA(a_2_11), .floatB(a_2_12) , .sum(s_2_6));
    floatAdd Add_2_7 (.mask(mask), .floatA(a_2_13), .floatB(a_2_14) , .sum(s_2_7));
    floatAdd Add_2_8 (.mask(mask), .floatA(a_2_15), .floatB(a_2_16) , .sum(s_2_8));
    floatAdd Add_2_9 (.mask(mask), .floatA(a_2_17), .floatB(a_2_18) , .sum(s_2_9));
    floatAdd Add_2_10 (.mask(mask), .floatA(a_2_19), .floatB(a_2_20) , .sum(s_2_10));
    floatAdd Add_2_11 (.mask(mask), .floatA(a_2_21), .floatB(a_2_22) , .sum(s_2_11));
    floatAdd Add_2_12 (.mask(mask), .floatA(a_2_23), .floatB(a_2_24) , .sum(s_2_12));
    floatAdd Add_2_13 (.mask(mask), .floatA(s_2_1), .floatB(s_2_2) , .sum(s_2_13));
    floatAdd Add_2_14 (.mask(mask), .floatA(s_2_3), .floatB(s_2_4) , .sum(s_2_14));
    floatAdd Add_2_15 (.mask(mask), .floatA(s_2_5), .floatB(s_2_6) , .sum(s_2_15));
    floatAdd Add_2_16 (.mask(mask), .floatA(s_2_7), .floatB(s_2_8) , .sum(s_2_16));
    floatAdd Add_2_17 (.mask(mask), .floatA(s_2_9), .floatB(s_2_10) , .sum(s_2_17));
    floatAdd Add_2_18 (.mask(mask), .floatA(s_2_11), .floatB(s_2_12) , .sum(s_2_18));
    floatAdd Add_2_19 (.mask(mask), .floatA(s_2_13), .floatB(s_2_14) , .sum(s_2_19));
    floatAdd Add_2_20 (.mask(mask), .floatA(s_2_15), .floatB(s_2_16) , .sum(s_2_20));
    floatAdd Add_2_21 (.mask(mask), .floatA(s_2_17), .floatB(s_2_18) , .sum(s_2_21));
    floatAdd Add_2_22 (.mask(mask), .floatA(s_2_19), .floatB(s_2_20) , .sum(s_2_22));
    floatAdd Add_2_23 (.mask(mask), .floatA(s_2_21), .floatB(s_2_22) , .sum(s_2_23));
    floatAdd Add_2_24 (.mask(mask), .floatA(s_2_23), .floatB(a_2_25) , .sum(out2_conv2));
    
    
    floatAdd Add_3_1 (.mask(mask), .floatA(a_3_1), .floatB(a_3_2) , .sum(s_3_1));
    floatAdd Add_3_2 (.mask(mask), .floatA(a_3_3), .floatB(a_3_4) , .sum(s_3_2));
    floatAdd Add_3_3 (.mask(mask), .floatA(a_3_5), .floatB(a_3_6) , .sum(s_3_3));
    floatAdd Add_3_4 (.mask(mask), .floatA(a_3_7), .floatB(a_3_8) , .sum(s_3_4));
    floatAdd Add_3_5 (.mask(mask), .floatA(a_3_9), .floatB(a_3_10) , .sum(s_3_5));
    floatAdd Add_3_6 (.mask(mask), .floatA(a_3_11), .floatB(a_3_12) , .sum(s_3_6));
    floatAdd Add_3_7 (.mask(mask), .floatA(a_3_13), .floatB(a_3_14) , .sum(s_3_7));
    floatAdd Add_3_8 (.mask(mask), .floatA(a_3_15), .floatB(a_3_16) , .sum(s_3_8));
    floatAdd Add_3_9 (.mask(mask), .floatA(a_3_17), .floatB(a_3_18) , .sum(s_3_9));
    floatAdd Add_3_10 (.mask(mask), .floatA(a_3_19), .floatB(a_3_20) , .sum(s_3_10));
    floatAdd Add_3_11 (.mask(mask), .floatA(a_3_21), .floatB(a_3_22) , .sum(s_3_11));
    floatAdd Add_3_12 (.mask(mask), .floatA(a_3_23), .floatB(a_3_24) , .sum(s_3_12));
    floatAdd Add_3_13 (.mask(mask), .floatA(s_3_1), .floatB(s_3_2) , .sum(s_3_13));
    floatAdd Add_3_14 (.mask(mask), .floatA(s_3_3), .floatB(s_3_4) , .sum(s_3_14));
    floatAdd Add_3_15 (.mask(mask), .floatA(s_3_5), .floatB(s_3_6) , .sum(s_3_15));
    floatAdd Add_3_16 (.mask(mask), .floatA(s_3_7), .floatB(s_3_8) , .sum(s_3_16));
    floatAdd Add_3_17 (.mask(mask), .floatA(s_3_9), .floatB(s_3_10) , .sum(s_3_17));
    floatAdd Add_3_18 (.mask(mask), .floatA(s_3_11), .floatB(s_3_12) , .sum(s_3_18));
    floatAdd Add_3_19 (.mask(mask), .floatA(s_3_13), .floatB(s_3_14) , .sum(s_3_19));
    floatAdd Add_3_20 (.mask(mask), .floatA(s_3_15), .floatB(s_3_16) , .sum(s_3_20));
    floatAdd Add_3_21 (.mask(mask), .floatA(s_3_17), .floatB(s_3_18) , .sum(s_3_21));
    floatAdd Add_3_22 (.mask(mask), .floatA(s_3_19), .floatB(s_3_20) , .sum(s_3_22));
    floatAdd Add_3_23 (.mask(mask), .floatA(s_3_21), .floatB(s_3_22) , .sum(s_3_23));
    floatAdd Add_3_24 (.mask(mask), .floatA(s_3_23), .floatB(a_3_25) , .sum(out3_conv2));
    
    
    floatAdd Add_4_1 (.mask(mask), .floatA(a_4_1), .floatB(a_4_2) , .sum(s_4_1));
    floatAdd Add_4_2 (.mask(mask), .floatA(a_4_3), .floatB(a_4_4) , .sum(s_4_2));
    floatAdd Add_4_3 (.mask(mask), .floatA(a_4_5), .floatB(a_4_6) , .sum(s_4_3));
    floatAdd Add_4_4 (.mask(mask), .floatA(a_4_7), .floatB(a_4_8) , .sum(s_4_4));
    floatAdd Add_4_5 (.mask(mask), .floatA(a_4_9), .floatB(a_4_10) , .sum(s_4_5));
    floatAdd Add_4_6 (.mask(mask), .floatA(a_4_11), .floatB(a_4_12) , .sum(s_4_6));
    floatAdd Add_4_7 (.mask(mask), .floatA(a_4_13), .floatB(a_4_14) , .sum(s_4_7));
    floatAdd Add_4_8 (.mask(mask), .floatA(a_4_15), .floatB(a_4_16) , .sum(s_4_8));
    floatAdd Add_4_9 (.mask(mask), .floatA(a_4_17), .floatB(a_4_18) , .sum(s_4_9));
    floatAdd Add_4_10 (.mask(mask), .floatA(a_4_19), .floatB(a_4_20) , .sum(s_4_10));
    floatAdd Add_4_11 (.mask(mask), .floatA(a_4_21), .floatB(a_4_22) , .sum(s_4_11));
    floatAdd Add_4_12 (.mask(mask), .floatA(a_4_23), .floatB(a_4_24) , .sum(s_4_12));
    floatAdd Add_4_13 (.mask(mask), .floatA(s_4_1), .floatB(s_4_2) , .sum(s_4_13));
    floatAdd Add_4_14 (.mask(mask), .floatA(s_4_3), .floatB(s_4_4) , .sum(s_4_14));
    floatAdd Add_4_15 (.mask(mask), .floatA(s_4_5), .floatB(s_4_6) , .sum(s_4_15));
    floatAdd Add_4_16 (.mask(mask), .floatA(s_4_7), .floatB(s_4_8) , .sum(s_4_16));
    floatAdd Add_4_17 (.mask(mask), .floatA(s_4_9), .floatB(s_4_10) , .sum(s_4_17));
    floatAdd Add_4_18 (.mask(mask), .floatA(s_4_11), .floatB(s_4_12) , .sum(s_4_18));
    floatAdd Add_4_19 (.mask(mask), .floatA(s_4_13), .floatB(s_4_14) , .sum(s_4_19));
    floatAdd Add_4_20 (.mask(mask), .floatA(s_4_15), .floatB(s_4_16) , .sum(s_4_20));
    floatAdd Add_4_21 (.mask(mask), .floatA(s_4_17), .floatB(s_4_18) , .sum(s_4_21));
    floatAdd Add_4_22 (.mask(mask), .floatA(s_4_19), .floatB(s_4_20) , .sum(s_4_22));
    floatAdd Add_4_23 (.mask(mask), .floatA(s_4_21), .floatB(s_4_22) , .sum(s_4_23));
    floatAdd Add_4_24 (.mask(mask), .floatA(s_4_23), .floatB(a_4_25) , .sum(out4_conv2));
    
    floatAdd Add_conv2_1(.mask(mask), .floatA(out1_conv2), .floatB(out2_conv2) , .sum(sum1));
    floatAdd Add_conv2_2(.mask(mask), .floatA(out3_conv2), .floatB(out4_conv2) , .sum(sum2));
    floatAdd Add_conv2_3(.mask(mask), .floatA(sum1), .floatB(sum2) , .sum(conv2_output));


always @(posedge clk) begin
if ( enable ) begin
e = e + 1;
     if ( i <= ImgInH - 1 ) begin 
        if ( j <= ImgInW -1  ) begin 
           RAM[0][i][j] = input_1;
           RAM[1][i][j] = input_2;
           RAM[2][i][j] = input_3;
           RAM[3][i][j] = input_4;
           j = j + 1;
           if ( j == ImgInW   ) begin
             i = i + 1;
             j = 0;
        end
    end 
end
else if ( i == (ImgInH) && j == 0) begin
   ready = 1;
   j = j + 1; 
end
//========================== FOR PADDING
for (k = 0; k < D; k = k + 1 )begin
    for (m = 0; m < 16; m = m + 1 )begin
        for (n = 12; n < 16; n = n + 1 )begin
        RAM[k][m][n] = 0;
        end
    end
end
for (k = 0; k < D; k = k + 1 )begin
    for (m = 12; m < 16; m = m + 1 )begin
        for (l = 0; l < 16; l = l + 1 )begin
        RAM[k][m][l] = 0;
        end
    end
end
end    
end 
//================================= start 
always @(posedge clk) begin
if (ready ) begin
     if ( a < ImgInH ) begin 
         if ( b < ImgInW-1 ) begin 
           b = b + 1;
           end else if ( b == ImgInW-1 && a != ImgInH  ) begin
              b = 0;
              a = a + 1;
              
              if (a == ImgInH) begin
              a = 0;
              b = 0;
              end 
            end
          
      end
   end 
if ( (a == ImgInH-1 ) && (b == ImgInW-2)  )
    begin
     if ( filter == 4'd7 ) //convolute the image 4 times
       begin
         filter = 4'd0;
       end
       else
          begin
           filter = filter + 1; 
                                  
        end
     end
end
endmodule