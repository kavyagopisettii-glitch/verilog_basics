`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 22:49:35
// Design Name: 
// Module Name: sr_ff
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


module sr_ff(
    input clk,
    input s,
    input r,
    output reg q,
    output q_bar
);

always @(posedge clk)
begin
    case ({s, r})
        2'b00: q <= q;      // Hold condition
        2'b01: q <= 1'b0;  // Reset
        2'b10: q <= 1'b1;  // Set
        2'b11: q <= 1'bx;  // Invalid condition
    endcase
end

assign q_bar = ~q;

endmodule

   