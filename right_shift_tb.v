`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.05.2026 23:01:59
// Design Name: 
// Module Name: right_shift_tb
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


module right_shift_tb;
reg clk,reset,serial_in;
wire[3:0]q;
right_shift uut(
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
    #10 reset=0;
    #10 serial_in=1;
    #10 serial_in=0;
    #10 serial_in=1;
    #10 serial_in=1;
    #20 $finish;
    end
endmodule
