`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 23:08:01
// Design Name: 
// Module Name: jk_ff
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

module jk_ff (
    input clk,
    input j,
    input k,
    output reg q
);

always @(posedge clk)
begin
    if (j == 0 && k == 0)
        q <= q;        // Hold
    else if (j == 0 && k == 1)
        q <= 0;        // Reset
    else if (j == 1 && k == 0)
        q <= 1;        // Set
    else
        q <= ~q;       // Toggle
end

endmodule

