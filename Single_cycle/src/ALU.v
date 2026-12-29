`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.06.2025 22:48:01
// Design Name: 
// Module Name: ALU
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


module ALU #(parameter N = 32)(
input [N-1:0] SrcA,
input [N-1:0] SrcB,
input [3:0] AluControl,
output reg [N-1:0] AluResult,
output reg Zero
    );
    always @(*)
    begin
        case (AluControl)
    4'b0000: AluResult = SrcA + SrcB;
    4'b0001: AluResult = SrcA - SrcB;
    4'b0010: AluResult = SrcA & SrcB;
    4'b0011: AluResult = SrcA | SrcB;
    4'b0100: AluResult = SrcA ^ SrcB;
    4'b0101: AluResult = $signed(SrcA) < $signed(SrcB);
    4'b0110: AluResult = SrcA < SrcB;
    4'b0111: AluResult = SrcA << SrcB[4:0];
    4'b1000: AluResult = SrcA >> SrcB[4:0];
    4'b1001: AluResult = $signed(SrcA) >>> SrcB[4:0];
    default: AluResult = 32'b0;
endcase
    Zero = (AluResult == 32'b0); 
    end
endmodule

