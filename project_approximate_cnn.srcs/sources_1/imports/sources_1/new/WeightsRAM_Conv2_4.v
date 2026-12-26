`timescale 1ns / 1ps


module WeightsRAM_Conv2_4#(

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
    
reg [DATA_WIDTH-1:0] weights4 [(F*F*K)-1:0];

  
    

    always@(posedge enable) //Hardcoded weights
    begin
   
   weights4[0] <= 16'b0010100010110011;
    weights4[1] <= 16'b1010001101000101;
    weights4[2] <= 16'b0010101101100011;
    weights4[3] <= 16'b0011001000010111;
    weights4[4] <= 16'b1011011101001001;
    weights4[5] <= 16'b0011010111111110;
    weights4[6] <= 16'b0010110110000100;
    weights4[7] <= 16'b0011001100000111;
    weights4[8] <= 16'b0011001001000111;
    weights4[9] <= 16'b1011010101101001;
    weights4[10] <= 16'b0011011010000011;
    weights4[11] <= 16'b0011000101100111;
    weights4[12] <= 16'b0011001100001111;
    weights4[13] <= 16'b0010111000001001;
    weights4[14] <= 16'b1011001101001101;
    weights4[15] <= 16'b0011000110001000;
    weights4[16] <= 16'b0001000011101010;
    weights4[17] <= 16'b0010110011011010;
    weights4[18] <= 16'b0010001110100001;
    weights4[19] <= 16'b0001111101011111;
    weights4[20] <= 16'b1010111001101000;
    weights4[21] <= 16'b0001110001100111;
    weights4[22] <= 16'b1011000110000010;
    weights4[23] <= 16'b0001001010001110;
    weights4[24] <= 16'b0011000110110001;
    weights4[25] <= 16'b0011001001000110;
    weights4[26] <= 16'b0011010001000111;
    weights4[27] <= 16'b0010101111011001;
    weights4[28] <= 16'b1010001001011001;
    weights4[29] <= 16'b1011001011110100;
    weights4[30] <= 16'b0011011011001001;
    weights4[31] <= 16'b0011100010111110;
    weights4[32] <= 16'b0011001011011000;
    weights4[33] <= 16'b0010111011000111;
    weights4[34] <= 16'b0011001110001000;
    weights4[35] <= 16'b0011010000100101;
    weights4[36] <= 16'b0011011011110100;
    weights4[37] <= 16'b0011010001101101;
    weights4[38] <= 16'b0011010011100111;
    weights4[39] <= 16'b0011001001110010;
    weights4[40] <= 16'b0011010100110010;
    weights4[41] <= 16'b0011001110010100;
    weights4[42] <= 16'b0011000001101111;
    weights4[43] <= 16'b0010110000001101;
    weights4[44] <= 16'b0010110101101010;
    weights4[45] <= 16'b0011010000111100;
    weights4[46] <= 16'b0011010011101110;
    weights4[47] <= 16'b1010001101010010;
    weights4[48] <= 16'b0010110000010111;
    weights4[49] <= 16'b0010100100001110;
    weights4[50] <= 16'b1011010100010111;
    weights4[51] <= 16'b1011001001110010;
    weights4[52] <= 16'b1011001101001000;
    weights4[53] <= 16'b1011000110001000;
    weights4[54] <= 16'b1010100101100000;
    weights4[55] <= 16'b1010110101001001;
    weights4[56] <= 16'b1011000001010101;
    weights4[57] <= 16'b1011010001111100;
    weights4[58] <= 16'b1011001100011011;
    weights4[59] <= 16'b1010101011010011;
    weights4[60] <= 16'b1011000110010011;
    weights4[61] <= 16'b1010111010100011;
    weights4[62] <= 16'b1011010010000101;
    weights4[63] <= 16'b1011000001100011;
    weights4[64] <= 16'b1010000010011100;
    weights4[65] <= 16'b1011001010010011;
    weights4[66] <= 16'b1010110100011000;
    weights4[67] <= 16'b1010011010001110;
    weights4[68] <= 16'b1011000001111000;
    weights4[69] <= 16'b1010110001100010;
    weights4[70] <= 16'b1010100100110010;
    weights4[71] <= 16'b0011001100010110;
    weights4[72] <= 16'b0010111001101101;
    weights4[73] <= 16'b0010110010110100;
    weights4[74] <= 16'b1010010011001010;
    weights4[75] <= 16'b0011001001111010;
    weights4[76] <= 16'b0011001111111010;
    weights4[77] <= 16'b0011000111100000;
    weights4[78] <= 16'b0010101101001111;
    weights4[79] <= 16'b0010110100001011;
    weights4[80] <= 16'b0010110100110110;
    weights4[81] <= 16'b1010010010110110;
    weights4[82] <= 16'b1011010100111010;
    weights4[83] <= 16'b0010100110011011;
    weights4[84] <= 16'b0010111000011001;
    weights4[85] <= 16'b0011000001010100;
    weights4[86] <= 16'b1011000111110011;
    weights4[87] <= 16'b1011011100011111;
    weights4[88] <= 16'b1010110100110111;
    weights4[89] <= 16'b1010101101111101;
    weights4[90] <= 16'b0010111110011100;
    weights4[91] <= 16'b1010100010001000;
    weights4[92] <= 16'b1011010111110011;
    weights4[93] <= 16'b1011010100011010;
    weights4[94] <= 16'b1011001000110100;
    weights4[95] <= 16'b0010111011000101;
    weights4[96] <= 16'b1010011101010010;
    weights4[97] <= 16'b1011000001100101;
    weights4[98] <= 16'b1010100111011001;
    weights4[99] <= 16'b1010001101010010;
    weights4[100] <= 16'b0011000111010000;
    weights4[101] <= 16'b0011010011010000;
    weights4[102] <= 16'b1010110000000011;
    weights4[103] <= 16'b1010111010101101;
    weights4[104] <= 16'b1010111110101001;
    weights4[105] <= 16'b1010010110001000;
    weights4[106] <= 16'b0010101101101001;
    weights4[107] <= 16'b1010101110101110;
    weights4[108] <= 16'b1011010010111110;
    weights4[109] <= 16'b1001010000011001;
    weights4[110] <= 16'b1010111111100011;
    weights4[111] <= 16'b1010011101011111;
    weights4[112] <= 16'b0010101010101110;
    weights4[113] <= 16'b1011001011000001;
    weights4[114] <= 16'b0010111110001111;
    weights4[115] <= 16'b0010110110111100;
    weights4[116] <= 16'b0010110011101001;
    weights4[117] <= 16'b0011001001010100;
    weights4[118] <= 16'b1011001111000000;
    weights4[119] <= 16'b1010001001110100;
    weights4[120] <= 16'b0010100110010101;
    weights4[121] <= 16'b0011000100001000;
    weights4[122] <= 16'b0010110110001100;
    weights4[123] <= 16'b1010110101011010;
    weights4[124] <= 16'b1011000000001100;
    weights4[125] <= 16'b0001001010001110;
    weights4[126] <= 16'b0010011001011001;
    weights4[127] <= 16'b0010101101001000;
    weights4[128] <= 16'b1010111100111010;
    weights4[129] <= 16'b1010101010101000;
    weights4[130] <= 16'b1010000000001011;
    weights4[131] <= 16'b1011000011011100;
    weights4[132] <= 16'b0010100101011101;
    weights4[133] <= 16'b1011000010000001;
    weights4[134] <= 16'b1010010000011111;
    weights4[135] <= 16'b1011000001110110;
    weights4[136] <= 16'b0010110011011111;
    weights4[137] <= 16'b1010011010000111;
    weights4[138] <= 16'b0010111001110000;
    weights4[139] <= 16'b0010011111111101;
    weights4[140] <= 16'b0010111100000101;
    weights4[141] <= 16'b0010111010110000;
    weights4[142] <= 16'b1010111010011011;
    weights4[143] <= 16'b1010110001011100;
    weights4[144] <= 16'b1011000001010000;
    weights4[145] <= 16'b0010101100110101;
    weights4[146] <= 16'b0010111111001111;
    weights4[147] <= 16'b1010100011011101;
    weights4[148] <= 16'b1010110000101100;
    weights4[149] <= 16'b0010110110001011;
    weights4[150] <= 16'b1010100000001000;
    weights4[151] <= 16'b0010100001001010;
    weights4[152] <= 16'b1010111100001111;
    weights4[153] <= 16'b1010100111100011;
    weights4[154] <= 16'b1011000011001000;
    weights4[155] <= 16'b1010010010000001;
    weights4[156] <= 16'b0010011010010100;
    weights4[157] <= 16'b1001111011011100;
    weights4[158] <= 16'b1001110010000001;
    weights4[159] <= 16'b1010111010011100;
    weights4[160] <= 16'b1010011000001011;
    weights4[161] <= 16'b1010100101110111;
    weights4[162] <= 16'b0001110001001101;
    weights4[163] <= 16'b0010110110111010;
    weights4[164] <= 16'b1010110010111100;
    weights4[165] <= 16'b0010110111110101;
    weights4[166] <= 16'b1010110111100000;
    weights4[167] <= 16'b1011000001100111;
    weights4[168] <= 16'b0010101001110000;
    weights4[169] <= 16'b0010111000111100;
    weights4[170] <= 16'b1010000100101100;
    weights4[171] <= 16'b0010110110001100;
    weights4[172] <= 16'b1011000001010111;
    weights4[173] <= 16'b0010010001111011;
    weights4[174] <= 16'b0010111101110110;
    weights4[175] <= 16'b1010010100111001;
    weights4[176] <= 16'b1010101111100110;
    weights4[177] <= 16'b1010111101001111;
    weights4[178] <= 16'b1010111011000101;
    weights4[179] <= 16'b1010111011111111;
    weights4[180] <= 16'b1010111110000111;
    weights4[181] <= 16'b1010100001101010;
    weights4[182] <= 16'b1011000000010110;
    weights4[183] <= 16'b1011000001100000;
    weights4[184] <= 16'b1010011111001000;
    weights4[185] <= 16'b0010100100011011;
    weights4[186] <= 16'b1010110111111001;
    weights4[187] <= 16'b1010111000000110;
    weights4[188] <= 16'b1010100101100100;
    weights4[189] <= 16'b1011000001110000;
    weights4[190] <= 16'b1010000101111010;
    weights4[191] <= 16'b1010110000001111;
    weights4[192] <= 16'b0011000010100010;
    weights4[193] <= 16'b1010011101001100;
    weights4[194] <= 16'b1010111000110101;
    weights4[195] <= 16'b0010011010101110;
    weights4[196] <= 16'b1010010111100011;
    weights4[197] <= 16'b0010110110110101;
    weights4[198] <= 16'b0011001111110000;
    weights4[199] <= 16'b0010111011000100;
    
    end
    
    always@ ( posedge clk )
    begin
        case(addr)
                4'd0:
                begin
                    weights <= {weights4[0],weights4[1],weights4[2],weights4[3],weights4[4],weights4[5],weights4[6],weights4[7],
                                weights4[8],weights4[9],weights4[10],weights4[11],weights4[12],weights4[13],weights4[14],weights4[15],
                                weights4[16],weights4[17],weights4[18],weights4[19],weights4[20],weights4[21],weights4[22],weights4[23],weights4[24]};
                end
                4'd1:
                begin
                    weights <= {weights4[25],weights4[26],weights4[27],weights4[28],weights4[29],weights4[30],weights4[31],weights4[32],
                                            weights4[33],weights4[34],weights4[35],weights4[36],weights4[37],weights4[38],weights4[39],weights4[40],
                                            weights4[41],weights4[42],weights4[43],weights4[44],weights4[45],weights4[46],weights4[47],weights4[48],weights4[49]}; 
                end
                4'd2:
                begin
                    weights <= {weights4[50],weights4[51],weights4[52],weights4[53],weights4[54],weights4[55],weights4[56],weights4[57],
                                            weights4[58],weights4[59],weights4[60],weights4[61],weights4[62],weights4[63],weights4[64],weights4[65],
                                            weights4[66],weights4[67],weights4[68],weights4[69],weights4[70],weights4[71],weights4[72],weights4[73],weights4[74]};
                end
                4'd3:
                begin
                    weights <= {weights4[75],weights4[76],weights4[77],weights4[78],weights4[79],weights4[80],weights4[81],weights4[82],
                                            weights4[83],weights4[84],weights4[85],weights4[86],weights4[87],weights4[88],weights4[89],weights4[90],
                                            weights4[91],weights4[92],weights4[93],weights4[94],weights4[95],weights4[96],weights4[97],weights4[98],weights4[99]};
                end
                4'd4:
                begin
                weights <= {weights4[100],weights4[101],weights4[102],weights4[103],weights4[104],weights4[105],weights4[106],weights4[107],
                                            weights4[108],weights4[109],weights4[110],weights4[111],weights4[112],weights4[113],weights4[114],weights4[115],
                                            weights4[116],weights4[117],weights4[118],weights4[119],weights4[120],weights4[121],weights4[122],weights4[123],weights4[124]};
    
                end
                4'd5:
                begin
                weights <= {weights4[125],weights4[126],weights4[127],weights4[128],weights4[129],weights4[130],weights4[131],weights4[132],
                                            weights4[133],weights4[134],weights4[135],weights4[136],weights4[137],weights4[138],weights4[139],weights4[140],
                                            weights4[141],weights4[142],weights4[143],weights4[144],weights4[145],weights4[146],weights4[147],weights4[148],weights4[149]};
    
                end
                4'd6:
                begin
                weights <= {weights4[150],weights4[151],weights4[152],weights4[153],weights4[154],weights4[155],weights4[156],weights4[157],
                                            weights4[158],weights4[159],weights4[160],weights4[161],weights4[162],weights4[163],weights4[164],weights4[165],
                                            weights4[166],weights4[167],weights4[168],weights4[169],weights4[170],weights4[171],weights4[172],weights4[173],weights4[174]};
        
                end
                4'd7:
                begin
                weights <= {weights4[175],weights4[176],weights4[177],weights4[178],weights4[179],weights4[180],weights4[181],weights4[182],
                                            weights4[183],weights4[184],weights4[185],weights4[186],weights4[187],weights4[188],weights4[189],weights4[190],
                                            weights4[191],weights4[192],weights4[193],weights4[194],weights4[195],weights4[196],weights4[197],weights4[198],weights4[199]};
    
                end
                default:
                begin
                    weights <= 400'd0;
                end
                
             endcase
    end
    
    
endmodule


