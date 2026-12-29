`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 23:05:07
// Design Name: 
// Module Name: riscvsingle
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


module riscvsingle(
input CLK, Reset,
output [31:0] PC,
input [31:0] Instr,
output MemWrite,
output [31:0] ALUResult, WriteData,
input [31:0] ReadData);

    wire RegWrite, ALUSrc, Jump, Zero, Jalr;
    wire [2:0] ImmSrc, ResultSrc; 
    wire [3:0] ALUControl;
    
    controller CONT(Instr[6:0], Instr[14:12], Instr[30], Zero, ResultSrc, MemWrite, PCSrc, ALUSrc, RegWrite, Jump, Jalr, ImmSrc, ALUControl);
    datapath DATA(CLK, Reset, ResultSrc, PCSrc, ALUSrc, RegWrite, ImmSrc, ALUControl, Zero, PC, Instr, ALUResult, WriteData, ReadData, Jalr); 

endmodule
