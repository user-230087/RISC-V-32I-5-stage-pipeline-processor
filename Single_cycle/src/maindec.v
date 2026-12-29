`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 23:02:38
// Design Name: 
// Module Name: maindec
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


module maindec(
input [6:0] op,
output [2:0] ResultSrc,
output MemWrite, Branch, ALUSrc, RegWrite, Jump, Jalr,
output [2:0] ImmSrc,
output [1:0] ALUOp
    );
    reg [13:0] controls;
    assign {RegWrite, ImmSrc, ALUSrc, MemWrite, ResultSrc, Branch, ALUOp, Jump, Jalr} = controls;
      
    always @(*)
    begin
    case(op)
    7'b0000011: controls = 14'b1_000_1_0_001_0_00_0_0;
    7'b0100011: controls = 14'b0_001_1_1_000_0_00_0_0; 
    7'b0110011: controls = 14'b1_000_0_0_000_0_10_0_0; 
    7'b1100011: controls = 14'b0_010_0_0_000_1_01_0_0; 
    7'b0010011: controls = 14'b1_000_1_0_000_0_10_0_0; 
    7'b1101111: controls = 14'b1_011_0_0_010_0_00_1_0;
    7'b0110111: controls = 14'b1_100_0_0_011_0_00_0_0;
    7'b0010111: controls = 14'b1_100_0_0_100_0_00_0_0; 
    7'b1100111: controls = 14'b1_000_1_0_010_0_00_0_1;
    default:    controls = 14'b0;
endcase
    end
endmodule
