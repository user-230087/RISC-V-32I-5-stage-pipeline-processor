`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 23:01:48
// Design Name: 
// Module Name: ALUDec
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


module ALUDec(
input op5,
input [2:0] funct3,
input funct7,
input [1:0] aluop,
output reg [3:0] ALUcontrol
    );
    wire RtypeSub;
    assign RtypeSub = funct7 & op5;
    always @(*)
    case (aluop)
    2'b00: ALUcontrol = 4'b0000;                          // add (load, store)
    2'b01: ALUcontrol = 4'b0001;                          // subtract (branch)
    default: case (funct3)
        3'b000: ALUcontrol = RtypeSub ? 4'b0001 : 4'b0000; // sub : add, addi
        3'b001: ALUcontrol = 4'b0111;                      // sll
        3'b010: ALUcontrol = 4'b0101;                      // slt
        3'b011: ALUcontrol = 4'b0110;                      // sltu
        3'b100: ALUcontrol = 4'b0100;                      // xor
        3'b101: ALUcontrol = funct7 ? 4'b1001 : 4'b1000;   // sra : srl
        3'b110: ALUcontrol = 4'b0011;                      // or
        3'b111: ALUcontrol = 4'b0010;                      // and
    endcase
endcase

endmodule
