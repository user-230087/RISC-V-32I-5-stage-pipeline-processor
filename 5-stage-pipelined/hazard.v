`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 07:55:52
// Design Name: 
// Module Name: hazard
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


module hazard(
input [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW, 
input [2:0] ResultSrcE, 
input RegWriteM, RegWriteW, PCSrcE, 
output reg [1:0] ForwardAE, ForwardBE, 
output Stall, FlushD, FlushE
    );
    
    always @(*) begin 
        if(RegWriteM && RdM != 0 && RdM == Rs1E) ForwardAE = 2'b10; 
        else if(RegWriteW && RdW != 0 && RdW == Rs1E) ForwardAE = 2'b01; 
        else ForwardAE = 2'b00; 
        
        if(RegWriteM && RdM != 0 && RdM == Rs2E) ForwardBE = 2'b10; 
        else if(RegWriteW && RdW != 0 && RdW == Rs2E) ForwardBE = 2'b01; 
        else ForwardBE = 2'b00; 
    end
    
    // load followed by an instruction that needs its value
    assign Stall = (ResultSrcE == 3'b001) && RdE != 0 && (RdE == Rs1D || RdE == Rs2D);
    assign FlushD = PCSrcE;
    assign FlushE = PCSrcE | Stall;
endmodule
