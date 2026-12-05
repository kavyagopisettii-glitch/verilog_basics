`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.05.2026 22:36:18
// Design Name: 
// Module Name: up_down_counter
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


module up_down_counter(
    input clk,
    input reset,
    input mode,          // mode = 1 → Up Counter
                         // mode = 0 → Down Counter
    output reg [3:0] q
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        q <= 4'b0000;

    else if(mode)
        q <= q + 1;

    else
        q <= q - 1;
end

endmodule
