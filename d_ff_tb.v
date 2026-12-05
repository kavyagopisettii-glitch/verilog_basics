`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 23:16:11
// Design Name: 
// Module Name: d_ff_tb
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


module d_ff_tb;
reg clk, d;
wire q;

// Instantiate module
d_ff uut (
    .clk(clk),
    .d(d),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    // Initial values
    clk = 0;
    d = 0;

    // Test cases
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;

    // Stop simulation
    #20 $finish;

end

endmodule

  