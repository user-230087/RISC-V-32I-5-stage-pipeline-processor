`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 08:08:07
// Design Name: 
// Module Name: ID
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


module ID(
input clk, reset, en, clr, 
input [31:0] instr1, instr2, instr3, 
output reg [31:0] instr1D, instr2D, instr3D
    );
    
    always @(posedge clk, negedge reset) begin 
        if(!reset) begin 
            instr1D <= 0; instr2D <= 0; instr3D <= 0;
        end
        else if(clr) begin 
            instr1D <= 0; instr2D <= 0; instr3D <= 0;
        end
        else if(en) begin 
            instr1D <= instr1; instr2D <= instr2; instr3D <= instr3;
        end
    end
endmodule
