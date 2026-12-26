`timescale 1ns / 1ps

//A PIXEL IS TAKEN AS INPUT AT EVERY CLOCK PULSE.
module FC_LAYER#(
parameter DATA_WIDTH = 16,
parameter ImgInW = 4,
parameter ImgInH = 4,
parameter Out_NODE = 10,
parameter W_Fully = 128
)(
input [DATA_WIDTH-1:0] input_fully,
input clk,
input enable,
input reset,
input [10:0] mask,
input [6:0] count,
input [3:0] read,
output reg done,
output reg [DATA_WIDTH-1:0] output_fully
 );
 
 wire NODE_DONE;
 wire  [DATA_WIDTH-1:0] Z0;
 wire  [DATA_WIDTH-1:0] Z1;
 wire  [DATA_WIDTH-1:0] Z2;
 wire  [DATA_WIDTH-1:0] Z3;
 wire  [DATA_WIDTH-1:0] Z4;
 wire  [DATA_WIDTH-1:0] Z5;
 wire  [DATA_WIDTH-1:0] Z6;
 wire  [DATA_WIDTH-1:0] Z7;
 wire  [DATA_WIDTH-1:0] Z8;
 wire  [DATA_WIDTH-1:0] Z9;
 reg [DATA_WIDTH-1:0] REGBLOCK [Out_NODE-1:0];



always@(posedge clk) done <= NODE_DONE;
 //CONNECT THE NODES 
 NODE_0 NODE_0 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z0),
 .done(NODE_DONE)
 );
 
 NODE_1 NODE_1 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z1),
 .done(NODE_DONE)
 );
 
 NODE_2 NODE_2 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z2),
 .done(NODE_DONE)
 );
 
 NODE_3 NODE_3 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z3),
 .done(NODE_DONE)
 );
 
 NODE_4 NODE_4 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z4),
 .done(NODE_DONE)
 );
 
 NODE_5 NODE_5 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z5),
 .done(NODE_DONE)
 );
 
 NODE_6 NODE_6 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z6),
 .done(NODE_DONE)
 );
 
 NODE_7 NODE_7 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z7),
 .done(NODE_DONE)
 );
 
 NODE_8 NODE_8 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z8),
 .done(NODE_DONE)
 );
 
 NODE_9 NODE_9 (
 .A(input_fully),
 .mask(mask),
 .step(count),
 .clk(clk),
 .enable(enable),
 .reset(reset),
 .OUT(Z9),
 .done(NODE_DONE)
 );
 

always@ ( posedge clk )
 begin
     if (NODE_DONE)
         begin
         done <= NODE_DONE;
         case(read)
             4'd0: output_fully<=REGBLOCK[0];
             4'd1: output_fully<=REGBLOCK[1];
             4'd2: output_fully<=REGBLOCK[2];
             4'd3: output_fully<=REGBLOCK[3];
             4'd4: output_fully<=REGBLOCK[4];
             4'd5: output_fully<=REGBLOCK[5];
             4'd6: output_fully<=REGBLOCK[6];
             4'd7: output_fully<=REGBLOCK[7];
             4'd8: output_fully<=REGBLOCK[8];
             4'd9: output_fully<=REGBLOCK[9];

             default: output_fully<= 16'd0;     
         endcase
         end
 end
always@ ( posedge clk )
begin
    if (NODE_DONE)
        begin
        
        REGBLOCK[0]<=Z0;
        REGBLOCK[1]<=Z1;
        REGBLOCK[2]<=Z2;
        REGBLOCK[3]<=Z3;
        REGBLOCK[4]<=Z4;
        REGBLOCK[5]<=Z5;
        REGBLOCK[6]<=Z6;
        REGBLOCK[7]<=Z7;
        REGBLOCK[8]<=Z8;
        REGBLOCK[9]<=Z9;
 
  end
  
end
 
endmodule