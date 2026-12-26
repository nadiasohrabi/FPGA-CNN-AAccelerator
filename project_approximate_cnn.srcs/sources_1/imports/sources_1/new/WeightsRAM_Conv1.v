`timescale 1ns / 1ps


module WeightsRAM_Conv1#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter F = 5,   // SIZE OF FILTER
parameter K = 4  //Number of filter
)(

input clk,
input enable,
input [1:0] addr,
output reg [F*F*DATA_WIDTH-1:0] weights

);
    
reg [DATA_WIDTH-1:0] weights1 [F*F-1:0];
reg [DATA_WIDTH-1:0] weights2 [F*F-1:0];
reg [DATA_WIDTH-1:0] weights3 [F*F-1:0];
reg [DATA_WIDTH-1:0] weights4 [F*F-1:0];
  
    

    always@(posedge enable) //Hardcoded weights
    begin
    
    weights1[0] <= 16'b1010011011101001;
    weights1[1] <= 16'b1011011111010101;
    weights1[2] <= 16'b1011011110100101;
    weights1[3] <= 16'b1011001100100001;
    weights1[4] <= 16'b0010100110011000;
    weights1[5] <= 16'b0011000111001110;
    weights1[6] <= 16'b1011010001111001;
    weights1[7] <= 16'b1011000001111011;
    weights1[8] <= 16'b1010110101001011;
    weights1[9] <= 16'b0010110011110110;
    weights1[10] <= 16'b0010110111100101;
    weights1[11] <= 16'b0010110111101111;
    weights1[12] <= 16'b0011001011010111;
    weights1[13] <= 16'b0011000011100010;
    weights1[14] <= 16'b0011010010010011;
    weights1[15] <= 16'b0011010011100011;
    weights1[16] <= 16'b0011011111010000;
    weights1[17] <= 16'b0011100101001011;
    weights1[18] <= 16'b0011011011011111;
    weights1[19] <= 16'b0011010001010100;
    weights1[20] <= 16'b0011001101101101;
    weights1[21] <= 16'b0011010100000100;
    weights1[22] <= 16'b0010110000011001;
    weights1[23] <= 16'b1010111111101001;
    weights1[24] <= 16'b0011000010111101;
    
    weights2[0] <= 16'b0010110111110000;
    weights2[1] <= 16'b0011100100110110;
    weights2[2] <= 16'b0011100010110001;
    weights2[3] <= 16'b1010100111110100;
    weights2[4] <= 16'b1011001010110101;
    weights2[5] <= 16'b1011000001000010;
    weights2[6] <= 16'b1010111110101000;
    weights2[7] <= 16'b0011100110101101;
    weights2[8] <= 16'b0011100000011001;
    weights2[9] <= 16'b1011001000000101;
    weights2[10] <= 16'b1010110111001100;
    weights2[11] <= 16'b1011100010011000;
    weights2[12] <= 16'b0010110001110011;
    weights2[13] <= 16'b0011100010001011;
    weights2[14] <= 16'b0011010010011101;
    weights2[15] <= 16'b0010011101110011;
    weights2[16] <= 16'b1011100100000011;
    weights2[17] <= 16'b0010111011101011;
    weights2[18] <= 16'b0011010101001010;
    weights2[19] <= 16'b0011010010101010;
    weights2[20] <= 16'b0011000000000001;
    weights2[21] <= 16'b1010111110100100;
    weights2[22] <= 16'b0010111000111101;
    weights2[23] <= 16'b0010010011101010;
    weights2[24] <= 16'b0011000001100110;
    
    weights3[0] <= 16'b1011000101001001;
    weights3[1] <= 16'b0011100011001011;
    weights3[2] <= 16'b0011011010010010;
    weights3[3] <= 16'b0011000001100111;
    weights3[4] <= 16'b0011010000000110;
    weights3[5] <= 16'b0011100100010100;
    weights3[6] <= 16'b0011100011000011;
    weights3[7] <= 16'b1011010000001011;
    weights3[8] <= 16'b1011001101100111;
    weights3[9] <= 16'b1010001010011011;
    weights3[10] <= 16'b0011011110010001;
    weights3[11] <= 16'b1011001111100000;
    weights3[12] <= 16'b1011010111111011;
    weights3[13] <= 16'b1011010001000010;
    weights3[14] <= 16'b0011001101000110;
    weights3[15] <= 16'b0010111010010100;
    weights3[16] <= 16'b1011000100001001;
    weights3[17] <= 16'b1011000010011110;
    weights3[18] <= 16'b1011000010110111;
    weights3[19] <= 16'b1011000000001011;
    weights3[20] <= 16'b0011000001111011;
    weights3[21] <= 16'b1010101110001101;
    weights3[22] <= 16'b0011000010101110;
    weights3[23] <= 16'b1010100110010001;
    weights3[24] <= 16'b0010011101010010;
    
    weights4[0] <= 16'b1011010000110001;
    weights4[1] <= 16'b0011011010001110;
    weights4[2] <= 16'b1010111010111111;
    weights4[3] <= 16'b1011100010010001;
    weights4[4] <= 16'b1011011001101110;
    weights4[5] <= 16'b1010010100011111;
    weights4[6] <= 16'b0011101010111011;
    weights4[7] <= 16'b0011011010001010;
    weights4[8] <= 16'b1011011110000110;
    weights4[9] <= 16'b1011100001111011;
    weights4[10] <= 16'b1010111010110010;
    weights4[11] <= 16'b0011011011001001;
    weights4[12] <= 16'b0011100000000001;
    weights4[13] <= 16'b1011000101000100;
    weights4[14] <= 16'b1011100100010010;
    weights4[15] <= 16'b0010100110110010;
    weights4[16] <= 16'b0011000000100010;
    weights4[17] <= 16'b0011000110110101;
    weights4[18] <= 16'b1010101100100001;
    weights4[19] <= 16'b1011011100000011;
    weights4[20] <= 16'b0011000101001011;
    weights4[21] <= 16'b0011010110011110;
    weights4[22] <= 16'b0011000100000111;
    weights4[23] <= 16'b1010111001000100;
    weights4[24] <= 16'b1011001010111011;

    end
    
    always@ ( posedge clk )
    begin
        case(addr)
            2'd0:
            begin
                weights <= {weights1[0],weights1[1],weights1[2],weights1[3],weights1[4],weights1[5],weights1[6],weights1[7],
                            weights1[8],weights1[9],weights1[10],weights1[11],weights1[12],weights1[13],weights1[14],weights1[15],
                            weights1[16],weights1[17],weights1[18],weights1[19],weights1[20],weights1[21],weights1[22],weights1[23],weights1[24]};
            end
            2'd1:
            begin
                weights <= {weights2[0],weights2[1],weights2[2],weights2[3],weights2[4],weights2[5],weights2[6],weights2[7],
                            weights2[8],weights2[9],weights2[10],weights2[11],weights2[12],weights2[13],weights2[14],weights2[15],
                            weights2[16],weights2[17],weights2[18],weights2[19],weights2[20],weights2[21],weights2[22],weights2[23],weights2[24]};            end
            2'd2:
            begin
                weights <= {weights3[0],weights3[1],weights3[2],weights3[3],weights3[4],weights3[5],weights3[6],weights3[7],
                            weights3[8],weights3[9],weights3[10],weights3[11],weights3[12],weights3[13],weights3[14],weights3[15],
                            weights3[16],weights3[17],weights3[18],weights3[19],weights3[20],weights3[21],weights3[22],weights3[23],weights3[24]};
            end
            2'd3:
            begin
                weights <= {weights4[0],weights4[1],weights4[2],weights4[3],weights4[4],weights4[5],weights4[6],weights4[7],
                            weights4[8],weights4[9],weights4[10],weights4[11],weights4[12],weights4[13],weights4[14],weights4[15],
                            weights4[16],weights4[17],weights4[18],weights4[19],weights4[20],weights4[21],weights4[22],weights4[23],weights4[24]};
            end
            
            default:
            begin
                weights <= 400'd0;
            end
            
         endcase
    end
    
    
endmodule


