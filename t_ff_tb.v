`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.05.2026 23:19:12
// Design Name: 
// Module Name: t_ff_tb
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


module t_ff_tb;

reg clk, t;
wire q;

// Instantiate module
t_ff uut (
    .clk(clk),
    .t(t),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial
 begin

    // Initial values
    clk = 0;
    t = 0;
    #10;
    // Hold
     t = 1;
     #40;

    // Toggle
     t =0;
     #20;

  

    // Stop simulation
    #20 $finish;

end

endmodule
