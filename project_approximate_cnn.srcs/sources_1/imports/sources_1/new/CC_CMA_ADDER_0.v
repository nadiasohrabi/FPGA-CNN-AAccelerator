`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2023 07:36:58 PM
// Design Name: 
// Module Name: CC_CMA_ADDER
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


module CC_CMA_ADDER_0(

input x,
input y,
input cin,
input mask ,
output reg s,
output reg cout

    );
    
reg P;
reg G;


always @(x or y or cin) begin

P = ( x & y & 1 ) | (( x & ~y ) | ( ~x & y));
G = x & y;

end

always @(x or y or P or cin or G) begin
    s = ( ~cin & P ) | ( cin & ~P );
    case (P)
        0 : cout = G;
        1 : cout = cin;
   endcase
end
endmodule
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2023 07:36:58 PM
// Design Name: 
// Module Name: CC_CMA_ADDER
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


module CC_CMA_ADDER_0(

input x,
input y,
input cin,
input mask ,
output reg s,
output reg cout

    );
    
reg P;
reg G;


always @(x or y or cin) begin

P = ( x & y & 1 ) | (( x & ~y ) | ( ~x & y));
G = x & y;

end

always @(x or y or P or cin or G) begin
    s = ( ~cin & P ) | ( cin & ~P );
    case (P)
        0 : cout = G;
        1 : cout = cin;
   endcase
end
endmodule
