`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 23:04:11
// Design Name: 
// Module Name: controller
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


module controller(
input [6:0] op,
input [2:0] funct3,
input funct7,
input zero,
output [2:0] ResultSrc,
output MemWrite,
output PCSrc, ALUSrc,
output RegWrite, Jump, Jalr,
output [2:0] ImmSrc,
output [3:0] ALUControl
    );
    wire [1:0] ALUop;
    wire branch;
    maindec M(op, ResultSrc, MemWrite, branch, ALUSrc, RegWrite, Jump, Jalr, ImmSrc, ALUop);
    ALUDec A(op[5], funct3, funct7, ALUop, ALUControl);
    
    assign PCSrc = zero & branch | Jump;
endmodule
