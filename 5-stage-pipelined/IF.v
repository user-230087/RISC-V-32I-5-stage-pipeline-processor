`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 08:29:04
// Design Name: 
// Module Name: IF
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


module IF(
input clk, reset, clr, 
input RegWriteD, 
input [2:0] ResultSrcD,
input MemWriteD, JumpD, BranchD, 
input [3:0] ALUControllerD,
input ALUSrcD,
input [2:0] ImmSrcD, 
input [31:0] RD1, RD2, PCD, 
input [4:0] RdD, 
input [31:0] ImmExtD, 
input [31:0] PCPlus4D, 
input JalrD, 
input [2:0] funct3D, 
input [4:0] Rs1D, Rs2D, 
output reg RegWriteE, 
output reg [2:0] ResultSrcE, 
output reg MemWriteE, JumpE, BranchE, 
output reg [3:0] ALUControllerE, 
output reg ALUSrcE, 
output reg [2:0] ImmSrcE, 
output reg [31:0] RE1, RE2, PCE, 
output reg [4:0] RdE, 
output reg [31:0] ImmExtE, 
output reg [31:0] PCPlus4E, 
output reg JalrE, 
output reg [2:0] funct3E, 
output reg [4:0] Rs1E, Rs2E
    );
    
    always @(posedge clk, negedge reset) begin 
        if(!reset) begin 
            RegWriteE <= 0; ResultSrcE <= 0; MemWriteE <= 0; JumpE <= 0; BranchE <= 0; 
            ALUControllerE <= 0; ALUSrcE <= 0; ImmSrcE <= 0; RE1 <= 0; RE2 <= 0; PCE <= 0; 
            RdE <= 0; ImmExtE <= 0;PCPlus4E <= 0; 
            JalrE <= 0; funct3E <= 0; Rs1E <= 0; Rs2E <= 0; 
        end
        else if(clr) begin 
            RegWriteE <= 0; ResultSrcE <= 0; MemWriteE <= 0; JumpE <= 0; BranchE <= 0; 
            ALUControllerE <= 0; ALUSrcE <= 0; ImmSrcE <= 0; RE1 <= 0; RE2 <= 0; PCE <= 0; 
            RdE <= 0; ImmExtE <= 0;PCPlus4E <= 0; 
            JalrE <= 0; funct3E <= 0; Rs1E <= 0; Rs2E <= 0; 
        end
        else begin 
            RegWriteE <= RegWriteD; ResultSrcE <= ResultSrcD; MemWriteE <= MemWriteD; JumpE <= JumpD; BranchE <= BranchD; 
            ALUControllerE <= ALUControllerD; ALUSrcE <= ALUSrcD; ImmSrcE <= ImmSrcD; RE1 <= RD1; RE2 <= RD2; PCE <= PCD; 
            RdE <= RdD; ImmExtE <= ImmExtD; PCPlus4E <= PCPlus4D;
            JalrE <= JalrD; funct3E <= funct3D; Rs1E <= Rs1D; Rs2E <= Rs2D; 
        end
    end
endmodule
