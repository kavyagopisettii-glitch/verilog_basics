`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.05.2026 22:45:51
// Design Name: 
// Module Name: left_shift_tb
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


module left_shift_tb;
reg clk,reset,serial_in;
wire[3:0]q;
left_shift uut(
            .clk(clk),
            .reset(reset),
            .serial_in(serial_in),
            .q(q)
    );
    always#5 clk=~clk;
    initial 
    begin
    clk=0;
    reset=1;
    serial_in=0;
    #10;
    reset=0;
    #10 serial_in=1;
    #10 serial_in=0;
    #10 serial_in=1;
    #10 serial_in=1;
    #40;
    $finish;
    end
    initial
    begin
    $monitor("Time=%0t|serial_in=%b|q=%b",$time,serial_in,q);
    end
endmodule
