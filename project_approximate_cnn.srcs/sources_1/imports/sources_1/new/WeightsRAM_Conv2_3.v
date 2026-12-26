`timescale 1ns / 1ps


module WeightsRAM_Conv2_3#(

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
    
reg [DATA_WIDTH-1:0] weights3 [(F*F*K)-1:0];

  
    

    always@(posedge enable) //Hardcoded weights
    begin
   
   
    weights3[0] <= 16'b1011100001101000;
    weights3[1] <= 16'b1011001110110010;
    weights3[2] <= 16'b0010111001100000;
    weights3[3] <= 16'b0011010001000011;
    weights3[4] <= 16'b0011001000010100;
    weights3[5] <= 16'b1011100000110111;
    weights3[6] <= 16'b1011010100011100;
    weights3[7] <= 16'b1010101001100011;
    weights3[8] <= 16'b0011011100000010;
    weights3[9] <= 16'b0011000100101101;
    weights3[10] <= 16'b1010110101111100;
    weights3[11] <= 16'b1011000011101110;
    weights3[12] <= 16'b1011001111011000;
    weights3[13] <= 16'b0011001000011101;
    weights3[14] <= 16'b0010111101100100;
    weights3[15] <= 16'b1010101100101110;
    weights3[16] <= 16'b1011001001111101;
    weights3[17] <= 16'b1011000101111011;
    weights3[18] <= 16'b0010110010101110;
    weights3[19] <= 16'b1010100000000010;
    weights3[20] <= 16'b1010110001110001;
    weights3[21] <= 16'b1011001010101110;
    weights3[22] <= 16'b1011000101111111;
    weights3[23] <= 16'b1010110001000000;
    weights3[24] <= 16'b1010101000001011;
    weights3[25] <= 16'b1010110110011101;
    weights3[26] <= 16'b1011001011010011;
    weights3[27] <= 16'b1011011011010000;
    weights3[28] <= 16'b1011010100011011;
    weights3[29] <= 16'b1010000110100010;
    weights3[30] <= 16'b1010110010000101;
    weights3[31] <= 16'b1010100011010111;
    weights3[32] <= 16'b1010110010000011;
    weights3[33] <= 16'b1011010101010111;
    weights3[34] <= 16'b0010100111100000;
    weights3[35] <= 16'b0010110000110110;
    weights3[36] <= 16'b0010110000111011;
    weights3[37] <= 16'b0010111111110000;
    weights3[38] <= 16'b1011000100101001;
    weights3[39] <= 16'b0011000110101010;
    weights3[40] <= 16'b1010111100010001;
    weights3[41] <= 16'b1010110101111010;
    weights3[42] <= 16'b0001111011000010;
    weights3[43] <= 16'b1011000010100110;
    weights3[44] <= 16'b0010111110100100;
    weights3[45] <= 16'b1010001100111000;
    weights3[46] <= 16'b0010100101100111;
    weights3[47] <= 16'b1010110011011111;
    weights3[48] <= 16'b0010111000101011;
    weights3[49] <= 16'b0011000100110011;
    weights3[50] <= 16'b1010110100011000;
    weights3[51] <= 16'b0010110000010111;
    weights3[52] <= 16'b1011000000000011;
    weights3[53] <= 16'b0010111011010111;
    weights3[54] <= 16'b0011010000011001;
    weights3[55] <= 16'b0010000000011001;
    weights3[56] <= 16'b1010100100110010;
    weights3[57] <= 16'b1010111011100011;
    weights3[58] <= 16'b1010101110000011;
    weights3[59] <= 16'b1010011110001101;
    weights3[60] <= 16'b1011000101111111;
    weights3[61] <= 16'b1011001110101100;
    weights3[62] <= 16'b0010100010111001;
    weights3[63] <= 16'b0011000111000110;
    weights3[64] <= 16'b1010010010110110;
    weights3[65] <= 16'b1011010001011010;
    weights3[66] <= 16'b0011001011010010;
    weights3[67] <= 16'b0010110101010010;
    weights3[68] <= 16'b0010010111101010;
    weights3[69] <= 16'b0010000111001001;
    weights3[70] <= 16'b1010110011000101;
    weights3[71] <= 16'b1010111011000001;
    weights3[72] <= 16'b0010101011111010;
    weights3[73] <= 16'b0011010010000111;
    weights3[74] <= 16'b1010101001110111;
    weights3[75] <= 16'b1010100100110010;
    weights3[76] <= 16'b1001111000100101;
    weights3[77] <= 16'b1011000101110110;
    weights3[78] <= 16'b1010011111001000;
    weights3[79] <= 16'b0011001101110001;
    weights3[80] <= 16'b1011010101001110;
    weights3[81] <= 16'b1011001000111001;
    weights3[82] <= 16'b0010100010110011;
    weights3[83] <= 16'b0010110011111001;
    weights3[84] <= 16'b0011011011111001;
    weights3[85] <= 16'b0010000100011111;
    weights3[86] <= 16'b1001001101011111;
    weights3[87] <= 16'b1010010010101001;
    weights3[88] <= 16'b0010110011100101;
    weights3[89] <= 16'b0010110011111110;
    weights3[90] <= 16'b1010101110100001;
    weights3[91] <= 16'b1011000111010010;
    weights3[92] <= 16'b1011010010100001;
    weights3[93] <= 16'b1011000000011011;
    weights3[94] <= 16'b1010100110000001;
    weights3[95] <= 16'b1001011010001110;
    weights3[96] <= 16'b1011010000101000;
    weights3[97] <= 16'b1011000101110100;
    weights3[98] <= 16'b0001010010000001;
    weights3[99] <= 16'b1011001000010011;
    weights3[100] <= 16'b1011000011001101;
    weights3[101] <= 16'b1011001111000111;
    weights3[102] <= 16'b1010101101111101;
    weights3[103] <= 16'b1011001010011001;
    weights3[104] <= 16'b0010110110010001;
    weights3[105] <= 16'b1010000110111100;
    weights3[106] <= 16'b1011001100110100;
    weights3[107] <= 16'b1010110101011011;
    weights3[108] <= 16'b0010110000010111;
    weights3[109] <= 16'b0011001001000010;
    weights3[110] <= 16'b0011011001000110;
    weights3[111] <= 16'b1011010010101110;
    weights3[112] <= 16'b1010111101100110;
    weights3[113] <= 16'b0011001001111010;
    weights3[114] <= 16'b0001110111110000;
    weights3[115] <= 16'b0011000111110100;
    weights3[116] <= 16'b1011001001011101;
    weights3[117] <= 16'b0010001110000111;
    weights3[118] <= 16'b0011001100000011;
    weights3[119] <= 16'b0010110111011110;
    weights3[120] <= 16'b0010110011100010;
    weights3[121] <= 16'b1010010111011101;
    weights3[122] <= 16'b0011001100111010;
    weights3[123] <= 16'b0001100100011111;
    weights3[124] <= 16'b1010101000010100;
    weights3[125] <= 16'b1010111111101110;
    weights3[126] <= 16'b1010001111001000;
    weights3[127] <= 16'b1010111110011001;
    weights3[128] <= 16'b1010110110010000;
    weights3[129] <= 16'b0010111100100001;
    weights3[130] <= 16'b1010111110001101;
    weights3[131] <= 16'b0010010011010000;
    weights3[132] <= 16'b1010011101100110;
    weights3[133] <= 16'b0010000101111010;
    weights3[134] <= 16'b1010111110001100;
    weights3[135] <= 16'b1011000101000010;
    weights3[136] <= 16'b1010100101100100;
    weights3[137] <= 16'b0010110000110000;
    weights3[138] <= 16'b0010100000001000;
    weights3[139] <= 16'b1010111101000100;
    weights3[140] <= 16'b1001110011010000;
    weights3[141] <= 16'b1010011100000100;
    weights3[142] <= 16'b0010110010001010;
    weights3[143] <= 16'b1010100010001011;
    weights3[144] <= 16'b1010111011111000;
    weights3[145] <= 16'b1010111000011110;
    weights3[146] <= 16'b1010101001011101;
    weights3[147] <= 16'b1010110111100010;
    weights3[148] <= 16'b1010111010001110;
    weights3[149] <= 16'b1010111011001110;
    weights3[150] <= 16'b1010101011111101;
    weights3[151] <= 16'b1011000000000100;
    weights3[152] <= 16'b1010000000110011;
    weights3[153] <= 16'b1010100111111110;
    weights3[154] <= 16'b0010100100110010;
    weights3[155] <= 16'b1011000010010010;
    weights3[156] <= 16'b1010110111011011;
    weights3[157] <= 16'b1011000100101101;
    weights3[158] <= 16'b1011000011110100;
    weights3[159] <= 16'b1011000001110001;
    weights3[160] <= 16'b0010101110101011;
    weights3[161] <= 16'b1010111000100011;
    weights3[162] <= 16'b1010110010101110;
    weights3[163] <= 16'b0010110111111010;
    weights3[164] <= 16'b1010110101100100;
    weights3[165] <= 16'b1010110101100010;
    weights3[166] <= 16'b0010011101011111;
    weights3[167] <= 16'b0011000001001101;
    weights3[168] <= 16'b1010101010010001;
    weights3[169] <= 16'b0010101100010001;
    weights3[170] <= 16'b1010111000101011;
    weights3[171] <= 16'b0010110110101100;
    weights3[172] <= 16'b0011000011010101;
    weights3[173] <= 16'b1010110100010111;
    weights3[174] <= 16'b1010000111111110;
    weights3[175] <= 16'b1011000101001101;
    weights3[176] <= 16'b1010100010001011;
    weights3[177] <= 16'b0010100111010110;
    weights3[178] <= 16'b1011000000010100;
    weights3[179] <= 16'b1011000010100000;
    weights3[180] <= 16'b0010111001011000;
    weights3[181] <= 16'b0010000110010101;
    weights3[182] <= 16'b1010110001111011;
    weights3[183] <= 16'b1010100001110100;
    weights3[184] <= 16'b1011000111111010;
    weights3[185] <= 16'b1001110010000001;
    weights3[186] <= 16'b0010000101101101;
    weights3[187] <= 16'b1010101011100011;
    weights3[188] <= 16'b1010000110100010;
    weights3[189] <= 16'b1010110000100010;
    weights3[190] <= 16'b1010110011111001;
    weights3[191] <= 16'b1010111011010111;
    weights3[192] <= 16'b1011000000011111;
    weights3[193] <= 16'b1011010010000101;
    weights3[194] <= 16'b1011010000110000;
    weights3[195] <= 16'b1010100010111001;
    weights3[196] <= 16'b1011000001101111;
    weights3[197] <= 16'b1011001110011001;
    weights3[198] <= 16'b1011000101010011;
    weights3[199] <= 16'b1011001100010111;

    end
    
    always@ ( posedge clk )
    begin
        case(addr)
                4'd0:
                begin
                    weights <= {weights3[0],weights3[1],weights3[2],weights3[3],weights3[4],weights3[5],weights3[6],weights3[7],
                                weights3[8],weights3[9],weights3[10],weights3[11],weights3[12],weights3[13],weights3[14],weights3[15],
                                weights3[16],weights3[17],weights3[18],weights3[19],weights3[20],weights3[21],weights3[22],weights3[23],weights3[24]};
                end
                4'd1:
                begin
                    weights <= {weights3[25],weights3[26],weights3[27],weights3[28],weights3[29],weights3[30],weights3[31],weights3[32],
                                            weights3[33],weights3[34],weights3[35],weights3[36],weights3[37],weights3[38],weights3[39],weights3[40],
                                            weights3[41],weights3[42],weights3[43],weights3[44],weights3[45],weights3[46],weights3[47],weights3[48],weights3[49]}; 
                end
                4'd2:
                begin
                    weights <= {weights3[50],weights3[51],weights3[52],weights3[53],weights3[54],weights3[55],weights3[56],weights3[57],
                                            weights3[58],weights3[59],weights3[60],weights3[61],weights3[62],weights3[63],weights3[64],weights3[65],
                                            weights3[66],weights3[67],weights3[68],weights3[69],weights3[70],weights3[71],weights3[72],weights3[73],weights3[74]};
                end
                4'd3:
                begin
                    weights <= {weights3[75],weights3[76],weights3[77],weights3[78],weights3[79],weights3[80],weights3[81],weights3[82],
                                            weights3[83],weights3[84],weights3[85],weights3[86],weights3[87],weights3[88],weights3[89],weights3[90],
                                            weights3[91],weights3[92],weights3[93],weights3[94],weights3[95],weights3[96],weights3[97],weights3[98],weights3[99]};
                end
                4'd4:
                begin
                weights <= {weights3[100],weights3[101],weights3[102],weights3[103],weights3[104],weights3[105],weights3[106],weights3[107],
                                            weights3[108],weights3[109],weights3[110],weights3[111],weights3[112],weights3[113],weights3[114],weights3[115],
                                            weights3[116],weights3[117],weights3[118],weights3[119],weights3[120],weights3[121],weights3[122],weights3[123],weights3[124]};
    
                end
                4'd5:
                begin
                weights <= {weights3[125],weights3[126],weights3[127],weights3[128],weights3[129],weights3[130],weights3[131],weights3[132],
                                            weights3[133],weights3[134],weights3[135],weights3[136],weights3[137],weights3[138],weights3[139],weights3[140],
                                            weights3[141],weights3[142],weights3[143],weights3[144],weights3[145],weights3[146],weights3[147],weights3[148],weights3[149]};
    
                end
                4'd6:
                begin
                weights <= {weights3[150],weights3[151],weights3[152],weights3[153],weights3[154],weights3[155],weights3[156],weights3[157],
                                            weights3[158],weights3[159],weights3[160],weights3[161],weights3[162],weights3[163],weights3[164],weights3[165],
                                            weights3[166],weights3[167],weights3[168],weights3[169],weights3[170],weights3[171],weights3[172],weights3[173],weights3[174]};
        
                end
                4'd7:
                begin
                weights <= {weights3[175],weights3[176],weights3[177],weights3[178],weights3[179],weights3[180],weights3[181],weights3[182],
                                            weights3[183],weights3[184],weights3[185],weights3[186],weights3[187],weights3[188],weights3[189],weights3[190],
                                            weights3[191],weights3[192],weights3[193],weights3[194],weights3[195],weights3[196],weights3[197],weights3[198],weights3[199]};
    
                end
                default:
                begin
                    weights <= 400'd0;
                end
                
             endcase
    end
    
    
endmodule


