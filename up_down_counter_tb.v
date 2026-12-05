`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.05.2026 22:39:50
// Design Name: 
// Module Name: up_down_counter_tb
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
//////////////////////////////////////////////////////////////////////////////////module
module up_down_counter_tb;

reg clk;
reg reset;
reg mode;
wire [3:0] q;

up_down_counter uut (
    .clk(clk),
    .reset(reset),
    .mode(mode),
    .q(q)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    mode = 1;

    #10 reset = 0;

    // Up counting
    #50 mode = 0;

    // Down counting
    #50 $finish;
end

initial
begin
    $monitor("Time = %0t  Reset = %b  Mode = %b  Q = %b",
              $time, reset, mode, q);
end

endmodule

  