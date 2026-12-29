`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 07:55:52
// Design Name: 
// Module Name: pipeline_design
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


module pipeline_design(
input CLK, Reset,
output [31:0] PC,
input [31:0] Instr,
output MemWrite,
output [31:0] ALUResult, WriteData,
input [31:0] ReadData,
output [2:0] funct3);
    
    wire rstn = ~Reset; 
    wire [31:0] d, instraddr, PCNext4; 
    
    wire [31:0] instrD, instraddrD, PCNext4D; 
    wire MemWriteD, ALUSrcD, BranchD, RegWriteD, JumpD, JalrD; 
    wire [1:0] ALUOpD; 
    wire [2:0] ImmSrcD, ResultSrcD; 
    wire [3:0] ALUControlD; 
    wire [31:0] SrcAD, WriteDataD, immextD, RD1D, RD2D; 
    
    wire RegWriteE, MemWriteE, JumpE, BranchE, ALUSrcE, JalrE, takenE, PCSrcE; 
    wire [2:0] ResultSrcE, ImmSrcE, funct3E; 
    wire [3:0] ALUControlE; 
    wire [4:0] RdE, Rs1E, Rs2E; 
    wire [31:0] RE1, RE2, PCE, ImmExtE, PCPlus4E; 
    wire [31:0] SrcAE, WriteDataE, SrcBE, ALUResultE, PCTargetE, PCTargetF; 
    reg [31:0] ResultE; 
    
    wire RegWriteM, MemWriteM; 
    wire [2:0] ResultSrcM, funct3M; 
    wire [4:0] RdM; 
    wire [31:0] ResultM, WriteDataM; 
    
    wire RegWriteW; 
    wire [2:0] ResultSrcW; 
    wire [4:0] RdW; 
    wire [31:0] ResultW, ReadDataW, WBDataW; 
    
    wire [1:0] ForwardAE, ForwardBE; 
    wire Stall, FlushD, FlushE; 
    
    // fetch
    flopenr #(32) pc(CLK, Reset, ~Stall, d, instraddr); 
    Adder PCPlus4(instraddr, 32'd4, PCNext4);
    mux2 #(32) PCsel(PCNext4, PCTargetF, PCSrcE, d);
    assign PC = instraddr; 
    
    ID ID(CLK, rstn, ~Stall, FlushD, Instr, instraddr, PCNext4, instrD, instraddrD, PCNext4D);
    
    // decode
    maindec M(instrD[6:0], ResultSrcD, MemWriteD, BranchD, ALUSrcD, RegWriteD, JumpD, JalrD, ImmSrcD, ALUOpD);
    ALUDec A(instrD[5], instrD[14:12], instrD[30], ALUOpD, ALUControlD);
    regfile rf(CLK, RegWriteW, instrD[19:15], instrD[24:20], RdW, WBDataW, SrcAD, WriteDataD);
    extend extend(instrD[31:7], ImmSrcD, immextD);
    
    // value being written back in this cycle
    assign RD1D = (RegWriteW && RdW != 0 && RdW == instrD[19:15]) ? WBDataW : SrcAD; 
    assign RD2D = (RegWriteW && RdW != 0 && RdW == instrD[24:20]) ? WBDataW : WriteDataD; 
    
    IF IF(CLK, rstn, FlushE, RegWriteD, ResultSrcD, MemWriteD, JumpD, BranchD, ALUControlD, ALUSrcD, ImmSrcD, 
          RD1D, RD2D, instraddrD, instrD[11:7], immextD, PCNext4D, JalrD, instrD[14:12], instrD[19:15], instrD[24:20], 
          RegWriteE, ResultSrcE, MemWriteE, JumpE, BranchE, ALUControlE, ALUSrcE, ImmSrcE, 
          RE1, RE2, PCE, RdE, ImmExtE, PCPlus4E, JalrE, funct3E, Rs1E, Rs2E);
    
    // execute
    mux3 #(32) fwdA(RE1, WBDataW, ResultM, ForwardAE, SrcAE); 
    mux3 #(32) fwdB(RE2, WBDataW, ResultM, ForwardBE, WriteDataE); 
    mux2 #(32) srcbmux(WriteDataE, ImmExtE, ALUSrcE, SrcBE); 
    ALU alu(SrcAE, SrcBE, ALUControlE, ALUResultE, ); 
    branch br(SrcAE, WriteDataE, funct3E, takenE); 
    Adder PCbranch(PCE, ImmExtE, PCTargetE); 
    assign PCSrcE = JumpE | JalrE | (BranchE & takenE); 
    assign PCTargetF = JalrE ? {ALUResultE[31:1], 1'b0} : PCTargetE; 
    
    always @(*) begin 
        case(ResultSrcE) 
        3'b010: ResultE = PCPlus4E; 
        3'b011: ResultE = ImmExtE; 
        3'b100: ResultE = PCTargetE; 
        default: ResultE = ALUResultE; 
        endcase
    end
    
    EX EX(CLK, rstn, RegWriteE, ResultSrcE, MemWriteE, funct3E, ResultE, WriteDataE, RdE, 
          RegWriteM, ResultSrcM, MemWriteM, funct3M, ResultM, WriteDataM, RdM);
    
    // memory
    assign MemWrite = MemWriteM; 
    assign ALUResult = ResultM; 
    assign WriteData = WriteDataM; 
    assign funct3 = funct3M; 
    
    MEM MEM(CLK, rstn, RegWriteM, ResultSrcM, ResultM, ReadData, RdM, 
            RegWriteW, ResultSrcW, ResultW, ReadDataW, RdW);
    
    // write back
    mux2 #(32) resultmux(ResultW, ReadDataW, ResultSrcW == 3'b001, WBDataW); 
    
    hazard HZ(instrD[19:15], instrD[24:20], Rs1E, Rs2E, RdE, RdM, RdW, ResultSrcE, RegWriteM, RegWriteW, PCSrcE, 
              ForwardAE, ForwardBE, Stall, FlushD, FlushE);
endmodule
