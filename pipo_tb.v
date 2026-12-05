`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:33:02
// Design Name: 
// Module Name: pipo_tb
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


module pipo_tb;

reg clk;
reg reset;
reg [3:0] parallel_in;
wire [3:0] parallel_out;

pipo uut (
    .clk(clk),
    .reset(reset),
    .parallel_in(parallel_in),
    .parallel_out(parallel_out)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    parallel_in = 4'b0000;

    #10 reset = 0;

    // Apply parallel inputs
    #10 parallel_in = 4'b1010;
    #10 parallel_in = 4'b1100;
    #10 parallel_in = 4'b1111;

    #30 $finish;
end

initial
begin
    $monitor("Time=%0t parallel_in=%b parallel_out=%b",
              $time, parallel_in, parallel_out);
end

endmodule
