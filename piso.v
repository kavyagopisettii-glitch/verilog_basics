`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.05.2026 22:21:18
// Design Name: 
// Module Name: piso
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


module piso(
    input clk,
    input reset,
    input load,
    input [3:0] parallel_in,
    output serial_out
);

reg [3:0] shift_reg;

always @(posedge clk or posedge reset)
begin
    if (reset)
        shift_reg <= 4'b0000;

    else if (load)
        shift_reg <= parallel_in;

    else
    begin
        shift_reg[3] <= shift_reg[2];
        shift_reg[2] <= shift_reg[1];
        shift_reg[1] <= shift_reg[0];
        shift_reg[0] <= 1'b0;
    end
end

assign serial_out = shift_reg[3];

endmodule
