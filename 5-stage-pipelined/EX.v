`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 07:55:52
// Design Name: 
// Module Name: EX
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


module EX(
input clk, reset, 
input RegWriteE, 
input [2:0] ResultSrcE, 
input MemWriteE, 
input [2:0] funct3E, 
input [31:0] ResultE, WriteDataE, 
input [4:0] RdE, 
output reg RegWriteM, 
output reg [2:0] ResultSrcM, 
output reg MemWriteM, 
output reg [2:0] funct3M, 
output reg [31:0] ResultM, WriteDataM, 
output reg [4:0] RdM
    );
    
    always @(posedge clk, negedge reset) begin 
        if(!reset) begin 
            RegWriteM <= 0; ResultSrcM <= 0; MemWriteM <= 0; funct3M <= 0; 
            ResultM <= 0; WriteDataM <= 0; RdM <= 0; 
        end
        else begin 
            RegWriteM <= RegWriteE; ResultSrcM <= ResultSrcE; MemWriteM <= MemWriteE; funct3M <= funct3E; 
            ResultM <= ResultE; WriteDataM <= WriteDataE; RdM <= RdE; 
        end
    end
endmodule
