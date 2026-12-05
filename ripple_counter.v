`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.05.2026 22:21:21
// Design Name: 
// Module Name: ripple_counter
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


module ripple_counter(
    input clk,
    input reset,
    output reg[3:0] q
);



always @(posedge clk or posedge reset)
begin
    if(reset)
        q <= 4'b0000;
    else
        q <= q + 1;
end

endmodule

