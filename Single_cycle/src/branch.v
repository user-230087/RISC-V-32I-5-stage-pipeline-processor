`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 20:09:17
// Design Name: 
// Module Name: branch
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


module branch(
input [31:0] A, B, 
input [2:0] funct3, 
output reg taken
    );
    
    always @(*) begin 
        case(funct3) 
        3'b000: taken = (A==B);
        3'b001: taken = (A!=B); 
        3'b100: taken = ($signed(A) < $signed(B)); 
        3'b101: taken = ($signed(A) >= $signed(B));
        3'b110: taken = (A < B);
        3'b111: taken = (A >= B);
        default: taken = 1'b0;
        endcase
    end
endmodule
