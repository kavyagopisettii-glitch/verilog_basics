`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.05.2026 22:36:01
// Design Name: 
// Module Name: left_shift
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


module left_shift(
                   input clk,
                   input reset,
                   input serial_in,
                   output reg[3:0]q
                    

    );
    always@(posedge clk)
    begin
    if(reset)
    q<=4'b0000;
    else
    q<={q[2:0],serial_in};
    end 
    
endmodule
