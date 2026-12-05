`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 22:50:25
// Design Name: 
// Module Name: sr_ff_tb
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






module sr_ff_tb;

reg clk, s, r;
wire q, q_bar;

// Instantiate the module
sr_ff uut (
    .clk(clk),
    .s(s),
    .r(r),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
always #5 clk = ~clk;
  
initial begin

    // Initial values
    clk = 0;
    s = 0;
    r = 0;

    // Set operation
    #10 s = 1; r = 0;

    // Reset operation
    #10 s = 0; r = 0;

    // Hold operation
    #10 s = 0; r = 1;

    // Invalid condition
    #10 s = 0; r = 0;
  

    // Stop simulation
    #10 $finish;

end

endmodule



   