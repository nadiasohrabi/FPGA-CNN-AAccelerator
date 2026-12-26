`timescale 1ns / 1ps


module WeightsRAM_Conv2_2#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 12,
parameter ImgInH = 12,
parameter F = 5,   // SIZE OF FILTER
parameter K = 8  //Number of filter
)(

input clk,
input enable,
input [3:0] addr,
output reg [F*F*DATA_WIDTH-1:0] weights

);
    
reg [DATA_WIDTH-1:0] weights2 [(F*F*K)-1:0];

  
    

    always@(posedge enable) //Hardcoded weights
    begin

   weights2[0] <= 16'b1011011110100110;
weights2[1] <= 16'b1010100100000101;
weights2[2] <= 16'b0011000011111101;
weights2[3] <= 16'b1010010001101110;
weights2[4] <= 16'b1011001000001110;
weights2[5] <= 16'b1011010011000011;
weights2[6] <= 16'b0011001100010011;
weights2[7] <= 16'b0011100010101010;
weights2[8] <= 16'b0010111100101101;
weights2[9] <= 16'b0001100010000001;
weights2[10] <= 16'b0010100110111001;
weights2[11] <= 16'b0011000001001010;
weights2[12] <= 16'b0011100000011011;
weights2[13] <= 16'b0010100011001010;
weights2[14] <= 16'b0010011001011001;
weights2[15] <= 16'b1010110001010010;
weights2[16] <= 16'b0010101000111001;
weights2[17] <= 16'b0011010111010101;
weights2[18] <= 16'b0011000001100101;
weights2[19] <= 16'b0010111110001100;
weights2[20] <= 16'b0010010111111110;
weights2[21] <= 16'b1010100010110011;
weights2[22] <= 16'b0011000000000010;
weights2[23] <= 16'b0011000110110111;
weights2[24] <= 16'b0010101111010010;
weights2[25] <= 16'b1010100010101100;
weights2[26] <= 16'b1010011010100001;
weights2[27] <= 16'b1011000001101101;
weights2[28] <= 16'b1011000010001100;
weights2[29] <= 16'b1010010101100111;
weights2[30] <= 16'b1010010100110010;
weights2[31] <= 16'b0010110001000101;
weights2[32] <= 16'b1010101110110001;
weights2[33] <= 16'b0001110001100111;
weights2[34] <= 16'b0010110101101101;
weights2[35] <= 16'b1010100111111110;
weights2[36] <= 16'b0010100110110010;
weights2[37] <= 16'b1011000001110111;
weights2[38] <= 16'b0011000000000111;
weights2[39] <= 16'b0011001101000101;
weights2[40] <= 16'b0010001000111111;
weights2[41] <= 16'b1010111110001000;
weights2[42] <= 16'b1011010101100110;
weights2[43] <= 16'b1011010001001010;
weights2[44] <= 16'b0010101111101001;
weights2[45] <= 16'b1011001000010110;
weights2[46] <= 16'b1011011000011101;
weights2[47] <= 16'b1011011010100110;
weights2[48] <= 16'b0010110100011011;
weights2[49] <= 16'b0011001101110100;
weights2[50] <= 16'b1010101100111000;
weights2[51] <= 16'b1010100110111001;
weights2[52] <= 16'b1011000100001110;
weights2[53] <= 16'b0001010011101010;
weights2[54] <= 16'b1001010101010011;
weights2[55] <= 16'b0010100010001011;
weights2[56] <= 16'b1011001010100110;
weights2[57] <= 16'b1011010011001000;
weights2[58] <= 16'b1011001110101110;
weights2[59] <= 16'b1010111010100000;
weights2[60] <= 16'b1010110110101101;
weights2[61] <= 16'b1011010101010110;
weights2[62] <= 16'b1011010000000010;
weights2[63] <= 16'b1011000001101111;
weights2[64] <= 16'b0011000010100100;
weights2[65] <= 16'b1011010011101111;
weights2[66] <= 16'b1011001001111010;
weights2[67] <= 16'b1011001001001100;
weights2[68] <= 16'b0010101100111000;
weights2[69] <= 16'b0011000111100001;
weights2[70] <= 16'b1011010001001000;
weights2[71] <= 16'b1011010010011100;
weights2[72] <= 16'b1010110100100010;
weights2[73] <= 16'b0010011011101001;
weights2[74] <= 16'b0011010101110001;
weights2[75] <= 16'b0011001100010010;
weights2[76] <= 16'b0011010001000100;
weights2[77] <= 16'b1010110000111000;
weights2[78] <= 16'b1011000101111001;
weights2[79] <= 16'b1011000101101101;
weights2[80] <= 16'b0011011011100111;
weights2[81] <= 16'b0011011011110100;
weights2[82] <= 16'b0010011001100000;
weights2[83] <= 16'b1010111011001111;
weights2[84] <= 16'b1011000011000101;
weights2[85] <= 16'b0010110011100000;
weights2[86] <= 16'b0011001100001101;
weights2[87] <= 16'b1010010100111001;
weights2[88] <= 16'b0010101000110010;
weights2[89] <= 16'b1011001010001100;
weights2[90] <= 16'b1010110010011100;
weights2[91] <= 16'b0010101101111101;
weights2[92] <= 16'b1010000010011100;
weights2[93] <= 16'b0010111111111001;
weights2[94] <= 16'b0011000000001100;
weights2[95] <= 16'b0011001101001000;
weights2[96] <= 16'b1010110101110100;
weights2[97] <= 16'b1011000100110010;
weights2[98] <= 16'b1010101110111000;
weights2[99] <= 16'b0010010010011100;
weights2[100] <= 16'b1011001101000111;
weights2[101] <= 16'b1011011000100001;
weights2[102] <= 16'b0010100101101101;
weights2[103] <= 16'b1011001000000111;
weights2[104] <= 16'b1011010000100100;
weights2[105] <= 16'b0011000111111101;
weights2[106] <= 16'b0011000111000011;
weights2[107] <= 16'b1010110101101101;
weights2[108] <= 16'b1011001101100000;
weights2[109] <= 16'b1010110111000011;
weights2[110] <= 16'b0011011111010010;
weights2[111] <= 16'b0011100101001011;
weights2[112] <= 16'b0011010110011010;
weights2[113] <= 16'b1011001000000101;
weights2[114] <= 16'b0001110101101101;
weights2[115] <= 16'b0010101101111010;
weights2[116] <= 16'b0011011101001000;
weights2[117] <= 16'b0011010100000101;
weights2[118] <= 16'b1011001000000100;
weights2[119] <= 16'b0011000011011111;
weights2[120] <= 16'b1010111101111101;
weights2[121] <= 16'b0011000010011110;
weights2[122] <= 16'b1010000100011111;
weights2[123] <= 16'b1011001110000110;
weights2[124] <= 16'b0010111011000101;
weights2[125] <= 16'b0010000110100010;
weights2[126] <= 16'b0010101001010011;
weights2[127] <= 16'b1010111110101000;
weights2[128] <= 16'b0001010000011001;
weights2[129] <= 16'b1011000001010010;
weights2[130] <= 16'b0010001010110101;
weights2[131] <= 16'b1010000110100010;
weights2[132] <= 16'b0010110001101001;
weights2[133] <= 16'b0010010101100111;
weights2[134] <= 16'b1010001100101011;
weights2[135] <= 16'b0010011101010010;
weights2[136] <= 16'b0010110011010011;
weights2[137] <= 16'b1010100101000011;
weights2[138] <= 16'b1011000010000001;
weights2[139] <= 16'b1010110111101000;
weights2[140] <= 16'b0010110001001000;
weights2[141] <= 16'b1010010001001101;
weights2[142] <= 16'b0010101101100110;
weights2[143] <= 16'b0010001101000101;
weights2[144] <= 16'b1010111101001101;
weights2[145] <= 16'b0010111000011000;
weights2[146] <= 16'b1011000100101001;
weights2[147] <= 16'b1010111011111011;
weights2[148] <= 16'b1010101101110110;
weights2[149] <= 16'b1010111000011101;
weights2[150] <= 16'b1011000001101101;
weights2[151] <= 16'b0010011011001111;
weights2[152] <= 16'b1011000100111111;
weights2[153] <= 16'b0010110001101111;
weights2[154] <= 16'b1011000011010110;
weights2[155] <= 16'b1010110100001000;
weights2[156] <= 16'b1011000101011011;
weights2[157] <= 16'b1010011101111010;
weights2[158] <= 16'b1011000011001101;
weights2[159] <= 16'b0010111011001100;
weights2[160] <= 16'b0011000010011100;
weights2[161] <= 16'b0010100111010011;
weights2[162] <= 16'b1010111001001110;
weights2[163] <= 16'b1010101111010101;
weights2[164] <= 16'b1010101011011001;
weights2[165] <= 16'b0011000010101110;
weights2[166] <= 16'b0010111010101011;
weights2[167] <= 16'b1011000001101100;
weights2[168] <= 16'b1010110110001110;
weights2[169] <= 16'b1010100111001100;
weights2[170] <= 16'b0010100110111001;
weights2[171] <= 16'b0010101111010010;
weights2[172] <= 16'b1010111010001001;
weights2[173] <= 16'b0010000100111001;
weights2[174] <= 16'b0010100011100100;
weights2[175] <= 16'b1001010000011001;
weights2[176] <= 16'b0001101010001110;
weights2[177] <= 16'b1011001011110100;
weights2[178] <= 16'b1011001111100111;
weights2[179] <= 16'b0010110011110100;
weights2[180] <= 16'b1001111100010001;
weights2[181] <= 16'b1011000011001110;
weights2[182] <= 16'b1010110111010000;
weights2[183] <= 16'b0010101000011000;
weights2[184] <= 16'b0011001011100011;
weights2[185] <= 16'b0010110011111110;
weights2[186] <= 16'b1010010011000011;
weights2[187] <= 16'b1011000011100100;
weights2[188] <= 16'b0001101101011111;
weights2[189] <= 16'b0011010001101010;
weights2[190] <= 16'b1010101000000100;
weights2[191] <= 16'b1010111110100011;
weights2[192] <= 16'b1010011000000100;
weights2[193] <= 16'b0010001000110010;
weights2[194] <= 16'b0010111011111011;
weights2[195] <= 16'b0010110001101001;
weights2[196] <= 16'b0010011110011010;
weights2[197] <= 16'b0011000110000011;
weights2[198] <= 16'b0011001011000001;
weights2[199] <= 16'b1010101010111111;

    end
    
    always@ ( posedge clk )
    begin
        case(addr)
                4'd0:
                begin
                    weights <= {weights2[0],weights2[1],weights2[2],weights2[3],weights2[4],weights2[5],weights2[6],weights2[7],
                                weights2[8],weights2[9],weights2[10],weights2[11],weights2[12],weights2[13],weights2[14],weights2[15],
                                weights2[16],weights2[17],weights2[18],weights2[19],weights2[20],weights2[21],weights2[22],weights2[23],weights2[24]};
                end
                4'd1:
                begin
                    weights <= {weights2[25],weights2[26],weights2[27],weights2[28],weights2[29],weights2[30],weights2[31],weights2[32],
                                            weights2[33],weights2[34],weights2[35],weights2[36],weights2[37],weights2[38],weights2[39],weights2[40],
                                            weights2[41],weights2[42],weights2[43],weights2[44],weights2[45],weights2[46],weights2[47],weights2[48],weights2[49]}; 
                end
                4'd2:
                begin
                    weights <= {weights2[50],weights2[51],weights2[52],weights2[53],weights2[54],weights2[55],weights2[56],weights2[57],
                                            weights2[58],weights2[59],weights2[60],weights2[61],weights2[62],weights2[63],weights2[64],weights2[65],
                                            weights2[66],weights2[67],weights2[68],weights2[69],weights2[70],weights2[71],weights2[72],weights2[73],weights2[74]};
                end
                4'd3:
                begin
                    weights <= {weights2[75],weights2[76],weights2[77],weights2[78],weights2[79],weights2[80],weights2[81],weights2[82],
                                            weights2[83],weights2[84],weights2[85],weights2[86],weights2[87],weights2[88],weights2[89],weights2[90],
                                            weights2[91],weights2[92],weights2[93],weights2[94],weights2[95],weights2[96],weights2[97],weights2[98],weights2[99]};
                end
                4'd4:
                begin
                weights <= {weights2[100],weights2[101],weights2[102],weights2[103],weights2[104],weights2[105],weights2[106],weights2[107],
                                            weights2[108],weights2[109],weights2[110],weights2[111],weights2[112],weights2[113],weights2[114],weights2[115],
                                            weights2[116],weights2[117],weights2[118],weights2[119],weights2[120],weights2[121],weights2[122],weights2[123],weights2[124]};
    
                end
                4'd5:
                begin
                weights <= {weights2[125],weights2[126],weights2[127],weights2[128],weights2[129],weights2[130],weights2[131],weights2[132],
                                            weights2[133],weights2[134],weights2[135],weights2[136],weights2[137],weights2[138],weights2[139],weights2[140],
                                            weights2[141],weights2[142],weights2[143],weights2[144],weights2[145],weights2[146],weights2[147],weights2[148],weights2[149]};
    
                end
                4'd6:
                begin
                weights <= {weights2[150],weights2[151],weights2[152],weights2[153],weights2[154],weights2[155],weights2[156],weights2[157],
                                            weights2[158],weights2[159],weights2[160],weights2[161],weights2[162],weights2[163],weights2[164],weights2[165],
                                            weights2[166],weights2[167],weights2[168],weights2[169],weights2[170],weights2[171],weights2[172],weights2[173],weights2[174]};
        
                end
                4'd7:
                begin
                weights <= {weights2[175],weights2[176],weights2[177],weights2[178],weights2[179],weights2[180],weights2[181],weights2[182],
                                            weights2[183],weights2[184],weights2[185],weights2[186],weights2[187],weights2[188],weights2[189],weights2[190],
                                            weights2[191],weights2[192],weights2[193],weights2[194],weights2[195],weights2[196],weights2[197],weights2[198],weights2[199]};
    
                end
                default:
                begin
                    weights <= 400'd0;
                end
                
             endcase
    end
    
    
endmodule
