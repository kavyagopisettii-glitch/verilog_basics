`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 23:09:52
// Design Name: 
// Module Name: jk_ff_tb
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


module jk_ff_tb;

reg clk, j, k;
wire q;

// Instantiate JK Flip-Flop
jk_ff uut (
    .clk(clk),
    .j(j),
    .k(k),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    // Initial values
    clk = 0;
    j = 0;
//    k = 0;

    // Hold condition
    #10 j = 0; k = 0;

    // Reset condition
    #10 j = 0; k = 1;

    // Set condition
    #10 j = 1; k = 0;

    // Toggle condition
    #10 j = 1; k = 1;

    // Stop simulation
    #20 $finish;

end

endmodule

  