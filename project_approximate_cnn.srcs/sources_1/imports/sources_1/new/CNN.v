`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/18/2023 12:17:02 AM
// Design Name: 
// Module Name: CNN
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


module CNN#(

parameter DATA_WIDTH = 16,
parameter ImgInW = 28,
parameter ImgInH = 28,
parameter channel = 1,
parameter channel2 = 4,
parameter channel3 = 8,
parameter ImgInH_pool2 = 4,
parameter ImgInW_pool2 = 4
)
(

input clk,
input reset,
input start,
input [10:0] mask,
output [DATA_WIDTH-1:0] CNN_output,
output write_strobe,
output reg done_CNN
);
    
//=========================== CONV1

wire [DATA_WIDTH-1:0] new_pixel;
wire [9:0] addra;
//reg conv1_start = 1'b1;
wire [DATA_WIDTH-1:0] conv1_output;
wire conv1_done;
wire read_bias;
reg  wea = 1'b0;

//=============================== Bias

wire [DATA_WIDTH-1:0] bias_out;
wire done_bias;

//=============================== relu1

wire [DATA_WIDTH-1:0] output_relu1;
wire relu1_done;

//================================maxpool1

wire [DATA_WIDTH-1:0] pooling_output_1,pooling_output_2,pooling_output_3,pooling_output_4;
wire [7:0] addr_pool;
reg [7:0] addr_reg;
wire done_pooling;

//================================conv2

wire [7:0] addr_conv2;
wire write_strobe_conv2;
reg start_conv2;
wire [DATA_WIDTH-1:0] conv2_output;

//=============================== Bias

wire [DATA_WIDTH-1:0] bias_out_conv2;
wire done_bias_conv2;

//=============================== relu1

wire [DATA_WIDTH-1:0] output_relu2;
wire relu2_done;

//================================maxpool2

wire [DATA_WIDTH-1:0] pooling2_output_1,pooling2_output_2,pooling2_output_3,pooling2_output_4,pooling2_output_5,pooling2_output_6,pooling2_output_7,pooling2_output_8;
wire done_pooling2;

//================================fully connected

reg [DATA_WIDTH-1:0] RAM_fully [channel3-1:0][ImgInW_pool2-1:0][ImgInH_pool2-1:0];
integer j = 0;
integer i = 0;
integer d = 0;
integer a = 0;
integer b = 0;
reg ready_fully;
reg [DATA_WIDTH-1:0] FC_input;
reg [6:0] FC_count = 7'h7F;
reg [3:0] FC_read = 4'd9;
wire [DATA_WIDTH-1:0] FC_output;
reg FC_start;
/*wire FC_done;
reg ws_FC = 1'b0;
reg ws_FC_done = 1'b0;
reg [4:0] ws_FC_count = 5'd0;*/
//============================ new image for conv1

new_image_1 image (
      .clka(clk),    // input wire clka
      .wea(wea),      // input wire [0 : 0] wea
      .addra(addra),  // input wire [11 : 0] addra
      .douta(new_pixel)  // output wire [7 : 0] douta
);

//============================== layer 1
     
Conv_Layer conv1(.clk(clk), .reset(reset), .start(start),.mask(mask),.pixel(new_pixel), .addr(addra), .conv1_output(conv1_output), .ws(conv1_done) , .done(read_bias));

bias bias_RAM (.clk(clk), .reset(reset),.start(conv1_done),.mask(mask), .x(conv1_output), .sum(bias_out), .done_bias(done_bias));

ReLU1 relu1(.clk(clk), .enable(done_bias), .input_relu(bias_out), .output_relu(output_relu1), .write_strobe(relu1_done));

MAXPOOL1 maxpool1( .pooling_input(output_relu1), .clk(clk), .start(relu1_done), .reset(reset),.done_pooling(done_pooling), 
.addr(addr_pool),.pooling_output_1(pooling_output_1),.pooling_output_2(pooling_output_2),.pooling_output_3(pooling_output_3),.pooling_output_4(pooling_output_4));

Conv2_Layer conv2 (.clk(clk),.reset(reset), .enable(done_pooling),.mask(mask),.input_1(pooling_output_1),.input_2(pooling_output_2),.input_3(pooling_output_3),.input_4(pooling_output_4),
.addr(addr_conv2),.write_strobe(write_strobe_conv2),.conv2_output(conv2_output));

bias_conv2 bias_RAM_conv2 (.clk(clk), .reset(reset),.start(write_strobe_conv2),.mask(mask), .x(conv2_output), .sum(bias_out_conv2), .done_bias(done_bias_conv2));

ReLU2 relu2(.clk(clk), .enable(done_bias_conv2), .input_relu(bias_out_conv2), .output_relu(output_relu2), .write_strobe(relu2_done));

MAXPOOL2 maxpool2( .pooling_input(output_relu2), .clk(clk), .start(done_bias_conv2), .reset(reset),.done_pooling(done_pooling2), 
.pooling_output_1(pooling2_output_1),.pooling_output_2(pooling2_output_2),.pooling_output_3(pooling2_output_3),.pooling_output_4(pooling2_output_4),.pooling_output_5(pooling2_output_5),
.pooling_output_6(pooling2_output_6),.pooling_output_7(pooling2_output_7),.pooling_output_8(pooling2_output_8));

 FC_LAYER FC( .input_fully(FC_input), .clk(clk), .enable(FC_start), .reset(reset),.mask(mask), .count(FC_count), .read(FC_read), .output_fully(CNN_output), .done(write_strobe));
    
 
//====================================INPUT FULLY CONNECTED

always @(posedge clk) begin
    if ( done_pooling2 ) begin
      if ( a <= ImgInW_pool2 - 1 ) begin
        if ( b <= ImgInH_pool2 -1 ) begin
        RAM_fully[0][a][b] = pooling2_output_1;
        RAM_fully[1][a][b] = pooling2_output_2;
        RAM_fully[2][a][b] = pooling2_output_3;
        RAM_fully[3][a][b] = pooling2_output_4;
        RAM_fully[4][a][b] = pooling2_output_5;
        RAM_fully[5][a][b] = pooling2_output_6;
        RAM_fully[6][a][b] = pooling2_output_7;
        RAM_fully[7][a][b] = pooling2_output_8;
        b = b + 1;
            if ( b == ImgInH_pool2  ) begin
            b = 0;
            a = a + 1;
                if ( a == ImgInW_pool2 ) begin
                a = 0;
                b = 0;
                ready_fully = 1;
                end
            end  
        end 
   end
     if ( ready_fully ) begin
        if ( d < channel3 ) begin
          if ( i <= ImgInW_pool2 - 1  ) begin  
            if ( j <= ImgInH_pool2 - 1 ) begin
             FC_input = RAM_fully[d][i][j];
             i = i + 1;
                  if ( i == ImgInW_pool2 ) begin
                   i = 0;
                   j = j + 1;
                    if ( j == ImgInW_pool2 ) begin
                        j = 0;
                        i = 0;
                        d = d + 1;
                    end
                 end
              end
           end    
        end
     end  
  end
 end  
//=========================================== START AND WEIGHT STEP FULLY CONNECTED

always @ (posedge clk)
    begin
        if( ready_fully)
        begin
            
            if(reset || FC_count == 127) FC_count <= 7'd0;
            else FC_count <= FC_count + 1;
            FC_start <= 1;
        end 
        else FC_start <= 0;
  
        if ( ~write_strobe ) FC_read = 0;
        else if ( write_strobe && FC_read < 4'd10 ) begin
        FC_read = FC_read + 1;
        end  
        if ( FC_read == 10 ) done_CNN = 1;
 end  
endmodule
