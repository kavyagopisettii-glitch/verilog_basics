`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 21:57:43
// Design Name: 
// Module Name: up_counter1_tb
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


module up_counter1_tb;
;

reg clk;
reg rst;
wire [3:0] q;

up_counter1 uut(
    .clk(clk),
    .rst(rst),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;

    #10 rst = 0;   // Release reset

    #100;

    $finish;
end

initial
begin
    $monitor("Time=%0t Reset=%b Count=%d", $time, rst, q);
end

endmodule

   