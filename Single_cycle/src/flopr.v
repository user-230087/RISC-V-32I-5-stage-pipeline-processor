`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 22:46:14
// Design Name: 
// Module Name: flopr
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


module flopr #(parameter WIDTH = 8) (
input CLK, reset,
input [WIDTH-1:0] d,
output reg [WIDTH-1:0] Q
    );
    always @(posedge CLK, posedge reset)
    begin 
    if(reset) Q <= 8'b0;
    else Q <= d;
    end
endmodule
