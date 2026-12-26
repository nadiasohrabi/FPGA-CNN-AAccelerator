`timescale 1ns / 1ps


module TB_CNN();


reg clk, reset,start;
reg [10:0] mask;
wire [15:0] CNN_output;

localparam PERIOD = 100;

always
	#(PERIOD/2) clk = ~clk;

    
initial begin

#0
  clk = 1'b0;
  mask = 11'b00000001111;
  reset = 1'b1;
  start = 1'b0;
#(PERIOD)
    reset = 1'b0;
    mask = 11'b00000001111;
    start = 1'b1;
  
end

CNN uut(
    .clk(clk),
    .mask(mask),
    .reset(reset),
    .start(start),
    .CNN_output(CNN_output)
    );

endmodule