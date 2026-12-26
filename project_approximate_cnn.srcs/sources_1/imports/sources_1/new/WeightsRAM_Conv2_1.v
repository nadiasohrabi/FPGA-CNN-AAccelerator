`timescale 1ns / 1ps


module WeightsRAM_Conv2_1#(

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
    
reg [DATA_WIDTH-1:0] weights1 [(F*F*K)-1:0];

  
    

    always@(posedge enable) //Hardcoded weights
    begin
    
    weights1[0] <= 16'b1011100000001001;
    weights1[1] <= 16'b1011001010111000;
    weights1[2] <= 16'b0010011100111111;
    weights1[3] <= 16'b0011010110000111;
    weights1[4] <= 16'b0010111011100000;
    weights1[5] <= 16'b1011000100000000;
    weights1[6] <= 16'b1011010001111010;
    weights1[7] <= 16'b1011010001110010;
    weights1[8] <= 16'b0010100110001110;
    weights1[9] <= 16'b0011001001011100;
    weights1[10] <= 16'b1010111010011001;
    weights1[11] <= 16'b1011000011110011;
    weights1[12] <= 16'b1011010010001010;
    weights1[13] <= 16'b0011001000101011;
    weights1[14] <= 16'b0010011011110111;
    weights1[15] <= 16'b0010101010110101;
    weights1[16] <= 16'b1010100010011000;
    weights1[17] <= 16'b1001101011000010;
    weights1[18] <= 16'b1010000001000000;
    weights1[19] <= 16'b0011000010110011;
    weights1[20] <= 16'b1011001001100110;
    weights1[21] <= 16'b1010110001100100;
    weights1[22] <= 16'b1011000101011011;
    weights1[23] <= 16'b1001111100010001;
    weights1[24] <= 16'b0010100101000110;
    weights1[25] <= 16'b1011001111000000;
    weights1[26] <= 16'b1011000011010011;
    weights1[27] <= 16'b1011001001001011;
    weights1[28] <= 16'b1011001111111001;
    weights1[29] <= 16'b0011010010011010;
    weights1[30] <= 16'b1001111010101000;
    weights1[31] <= 16'b1010100001010111;
    weights1[32] <= 16'b1010100110111111;
    weights1[33] <= 16'b1010110100010101;
    weights1[34] <= 16'b0011011001111000;
    weights1[35] <= 16'b1011010000001100;
    weights1[36] <= 16'b1011011001110011;
    weights1[37] <= 16'b1011000100010101;
    weights1[38] <= 16'b1011010001110111;
    weights1[39] <= 16'b0010111000111111;
    weights1[40] <= 16'b1011000001101111;
    weights1[41] <= 16'b1010101110111000;
    weights1[42] <= 16'b1011000011000101;
    weights1[43] <= 16'b1010101100011011;
    weights1[44] <= 16'b0010111001010011;
    weights1[45] <= 16'b0011000101011011;
    weights1[46] <= 16'b1010011110110101;
    weights1[47] <= 16'b0010110111000011;
    weights1[48] <= 16'b0010110101001101;
    weights1[49] <= 16'b0011001001001011;
    weights1[50] <= 16'b0011001011000100;
    weights1[51] <= 16'b0011000110001011;
    weights1[52] <= 16'b0011010001100011;
    weights1[53] <= 16'b0011000010101110;
    weights1[54] <= 16'b1010101001110111;
    weights1[55] <= 16'b0010111000010100;
    weights1[56] <= 16'b0011011111110100;
    weights1[57] <= 16'b0011011000010100;
    weights1[58] <= 16'b0011010101001000;
    weights1[59] <= 16'b0011100001000011;
    weights1[60] <= 16'b0010101011011100;
    weights1[61] <= 16'b0011010001000100;
    weights1[62] <= 16'b0011001110110000;
    weights1[63] <= 16'b0011001101110010;
    weights1[64] <= 16'b0011000001011110;
    weights1[65] <= 16'b1011010001011101;
    weights1[66] <= 16'b0011000111100011;
    weights1[67] <= 16'b0011011000010110;
    weights1[68] <= 16'b1010010111010000;
    weights1[69] <= 16'b1011001100111100;
    weights1[70] <= 16'b0010011001010011;
    weights1[71] <= 16'b0010111000111111;
    weights1[72] <= 16'b0010111111001010;
    weights1[73] <= 16'b1011010001101001;
    weights1[74] <= 16'b1011010100001101;
    weights1[75] <= 16'b1011011101101111;
    weights1[76] <= 16'b1010010100101100;
    weights1[77] <= 16'b0011010000011001;
    weights1[78] <= 16'b0011011001110011;
    weights1[79] <= 16'b0010111110110001;
    weights1[80] <= 16'b1011011000000000;
    weights1[81] <= 16'b0011000100111011;
    weights1[82] <= 16'b0011000011111001;
    weights1[83] <= 16'b0011010110001110;
    weights1[84] <= 16'b0010111100001110;
    weights1[85] <= 16'b1010100011001010;
    weights1[86] <= 16'b1011010011001100;
    weights1[87] <= 16'b0010111001111111;
    weights1[88] <= 16'b0011000111101001;
    weights1[89] <= 16'b0010100000011111;
    weights1[90] <= 16'b1011000001000110;
    weights1[91] <= 16'b1011001010011010;
    weights1[92] <= 16'b0010100110001000;
    weights1[93] <= 16'b1011000000000001;
    weights1[94] <= 16'b1010100110001011;
    weights1[95] <= 16'b0010001001100110;
    weights1[96] <= 16'b1011000110110011;
    weights1[97] <= 16'b1010111100101110;
    weights1[98] <= 16'b1010111010011100;
    weights1[99] <= 16'b1011000000101011;
    weights1[100] <= 16'b0011010000000100;
    weights1[101] <= 16'b0010101000110010;
    weights1[102] <= 16'b1010110001101110;
    weights1[103] <= 16'b1010110000000111;
    weights1[104] <= 16'b0010101010010100;
    weights1[105] <= 16'b0011000100100100;
    weights1[106] <= 16'b0010111101000000;
    weights1[107] <= 16'b1011000111001010;
    weights1[108] <= 16'b1011000111010000;
    weights1[109] <= 16'b1010110010000001;
    weights1[110] <= 16'b1011010001101001;
    weights1[111] <= 16'b1010111110001000;
    weights1[112] <= 16'b1011000100110100;
    weights1[113] <= 16'b1010110110111100;
    weights1[114] <= 16'b1010111110100100;
    weights1[115] <= 16'b1011001111010110;
    weights1[116] <= 16'b0010010000010010;
    weights1[117] <= 16'b0010010110101111;
    weights1[118] <= 16'b1010011000010001;
    weights1[119] <= 16'b1011000001111010;
    weights1[120] <= 16'b0011000101001101;
    weights1[121] <= 16'b0011001111001100;
    weights1[122] <= 16'b1010100100100010;
    weights1[123] <= 16'b1011000110111000;
    weights1[124] <= 16'b1010100011100100;
    weights1[125] <= 16'b1010011101011111;
    weights1[126] <= 16'b1010100110011011;
    weights1[127] <= 16'b1010110101101010;
    weights1[128] <= 16'b1011000000011101;
    weights1[129] <= 16'b0010011010101000;
    weights1[130] <= 16'b1010111011001100;
    weights1[131] <= 16'b1010010110001000;
    weights1[132] <= 16'b0010011000100101;
    weights1[133] <= 16'b1010101111101100;
    weights1[134] <= 16'b1010010100000101;
    weights1[135] <= 16'b1001100010110110;
    weights1[136] <= 16'b0010010100111111;
    weights1[137] <= 16'b1010110111111110;
    weights1[138] <= 16'b0010100001001101;
    weights1[139] <= 16'b1010111110100110;
    weights1[140] <= 16'b1010101010110101;
    weights1[141] <= 16'b1011001100110001;
    weights1[142] <= 16'b1010110111011110;
    weights1[143] <= 16'b1010101011100000;
    weights1[144] <= 16'b1001111011011100;
    weights1[145] <= 16'b1010110010011000;
    weights1[146] <= 16'b0010000001001101;
    weights1[147] <= 16'b0010000111100011;
    weights1[148] <= 16'b0010100000111101;
    weights1[149] <= 16'b1011000011111011;
    weights1[150] <= 16'b0010100100011000;
    weights1[151] <= 16'b1010111101000111;
    weights1[152] <= 16'b0010110011111011;
    weights1[153] <= 16'b1010101000110010;
    weights1[154] <= 16'b1010110110000110;
    weights1[155] <= 16'b0011000010000110;
    weights1[156] <= 16'b0010111011001111;
    weights1[157] <= 16'b0010110101110010;
    weights1[158] <= 16'b0010000110101111;
    weights1[159] <= 16'b1010001100010001;
    weights1[160] <= 16'b0010001011101001;
    weights1[161] <= 16'b0010011011110000;
    weights1[162] <= 16'b0010111101111000;
    weights1[163] <= 16'b0010101101110011;
    weights1[164] <= 16'b1010111100000100;
    weights1[165] <= 16'b0010110010000011;
    weights1[166] <= 16'b0011000110001101;
    weights1[167] <= 16'b0011001000011000;
    weights1[168] <= 16'b0010011001100000;
    weights1[169] <= 16'b1010000011000011;
    weights1[170] <= 16'b1011001111101111;
    weights1[171] <= 16'b1011010000000110;
    weights1[172] <= 16'b1011001010000011;
    weights1[173] <= 16'b1011000111101100;
    weights1[174] <= 16'b1001010101010011;
    weights1[175] <= 16'b0010110110101010;
    weights1[176] <= 16'b0010110100011000;
    weights1[177] <= 16'b1010000111001001;
    weights1[178] <= 16'b1011001000111001;
    weights1[179] <= 16'b0011001001001111;
    weights1[180] <= 16'b0011000001010110;
    weights1[181] <= 16'b0011001000001100;
    weights1[182] <= 16'b1011001000011001;
    weights1[183] <= 16'b1010111101000010;
    weights1[184] <= 16'b0010011110111011;
    weights1[185] <= 16'b0010110011001110;
    weights1[186] <= 16'b0010010111111110;
    weights1[187] <= 16'b1011000101101110;
    weights1[188] <= 16'b1011010011101011;
    weights1[189] <= 16'b1011011010001110;
    weights1[190] <= 16'b0010110000001101;
    weights1[191] <= 16'b0011001010100100;
    weights1[192] <= 16'b0011100000010100;
    weights1[193] <= 16'b0011010111101101;
    weights1[194] <= 16'b1011001011100001;
    weights1[195] <= 16'b0011000111001000;
    weights1[196] <= 16'b0011010110110010;
    weights1[197] <= 16'b0011011111001000;
    weights1[198] <= 16'b0011010100011110;
    weights1[199] <= 16'b0011001011001100;

   
    end
    
    always@ ( posedge clk )
    begin
        case(addr)
            4'd0:
            begin
                weights <= {weights1[0],weights1[1],weights1[2],weights1[3],weights1[4],weights1[5],weights1[6],weights1[7],
                            weights1[8],weights1[9],weights1[10],weights1[11],weights1[12],weights1[13],weights1[14],weights1[15],
                            weights1[16],weights1[17],weights1[18],weights1[19],weights1[20],weights1[21],weights1[22],weights1[23],weights1[24]};
            end
            4'd1:
            begin
                weights <= {weights1[25],weights1[26],weights1[27],weights1[28],weights1[29],weights1[30],weights1[31],weights1[32],
                                        weights1[33],weights1[34],weights1[35],weights1[36],weights1[37],weights1[38],weights1[39],weights1[40],
                                        weights1[41],weights1[42],weights1[43],weights1[44],weights1[45],weights1[46],weights1[47],weights1[48],weights1[49]}; 
            end
            4'd2:
            begin
                weights <= {weights1[50],weights1[51],weights1[52],weights1[53],weights1[54],weights1[55],weights1[56],weights1[57],
                                        weights1[58],weights1[59],weights1[60],weights1[61],weights1[62],weights1[63],weights1[64],weights1[65],
                                        weights1[66],weights1[67],weights1[68],weights1[69],weights1[70],weights1[71],weights1[72],weights1[73],weights1[74]};
            end
            4'd3:
            begin
                weights <= {weights1[75],weights1[76],weights1[77],weights1[78],weights1[79],weights1[80],weights1[81],weights1[82],
                                        weights1[83],weights1[84],weights1[85],weights1[86],weights1[87],weights1[88],weights1[89],weights1[90],
                                        weights1[91],weights1[92],weights1[93],weights1[94],weights1[95],weights1[96],weights1[97],weights1[98],weights1[99]};
            end
            4'd4:
            begin
            weights <= {weights1[100],weights1[101],weights1[102],weights1[103],weights1[104],weights1[105],weights1[106],weights1[107],
                                        weights1[108],weights1[109],weights1[110],weights1[111],weights1[112],weights1[113],weights1[114],weights1[115],
                                        weights1[116],weights1[117],weights1[118],weights1[119],weights1[120],weights1[121],weights1[122],weights1[123],weights1[124]};

            end
            4'd5:
            begin
            weights <= {weights1[125],weights1[126],weights1[127],weights1[128],weights1[129],weights1[130],weights1[131],weights1[132],
                                        weights1[133],weights1[134],weights1[135],weights1[136],weights1[137],weights1[138],weights1[139],weights1[140],
                                        weights1[141],weights1[142],weights1[143],weights1[144],weights1[145],weights1[146],weights1[147],weights1[148],weights1[149]};

            end
            4'd6:
            begin
            weights <= {weights1[150],weights1[151],weights1[152],weights1[153],weights1[154],weights1[155],weights1[156],weights1[157],
                                        weights1[158],weights1[159],weights1[160],weights1[161],weights1[162],weights1[163],weights1[164],weights1[165],
                                        weights1[166],weights1[167],weights1[168],weights1[169],weights1[170],weights1[171],weights1[172],weights1[173],weights1[174]};
    
            end
            4'd7:
            begin
            weights <= {weights1[175],weights1[176],weights1[177],weights1[178],weights1[179],weights1[180],weights1[181],weights1[182],
                                        weights1[183],weights1[184],weights1[185],weights1[186],weights1[187],weights1[188],weights1[189],weights1[190],
                                        weights1[191],weights1[192],weights1[193],weights1[194],weights1[195],weights1[196],weights1[197],weights1[198],weights1[199]};

            end
            default:
            begin
                weights <= 400'd0;
            end
            
         endcase
    end
    
    
endmodule


