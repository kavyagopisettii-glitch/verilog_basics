`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.05.2026 23:00:22
// Design Name: 
// Module Name: right_shift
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


module right_shift(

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
    q<={serial_in,q[3:1]};
    end 
    
endmodule

  