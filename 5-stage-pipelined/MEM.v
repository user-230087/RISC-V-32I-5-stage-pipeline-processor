`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 07:55:52
// Design Name: 
// Module Name: MEM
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


module MEM(
input clk, reset, 
input RegWriteM, 
input [2:0] ResultSrcM, 
input [31:0] ResultM, ReadDataM, 
input [4:0] RdM, 
output reg RegWriteW, 
output reg [2:0] ResultSrcW, 
output reg [31:0] ResultW, ReadDataW, 
output reg [4:0] RdW
    );
    
    always @(posedge clk, negedge reset) begin 
        if(!reset) begin 
            RegWriteW <= 0; ResultSrcW <= 0; ResultW <= 0; ReadDataW <= 0; RdW <= 0; 
        end
        else begin 
            RegWriteW <= RegWriteM; ResultSrcW <= ResultSrcM; ResultW <= ResultM; ReadDataW <= ReadDataM; RdW <= RdM; 
        end
    end
endmodule
