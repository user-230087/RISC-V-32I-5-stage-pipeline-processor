`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.07.2025 16:46:52
// Design Name: 
// Module Name: dmem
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

module dmem(
    input CLK, we,
    input [2:0] funct3,
    input [31:0] a, wd,
    output reg [31:0] rd
);
    reg [31:0] RAM[63:0];

    wire [31:0] word = RAM[a[31:2]];
    wire [7:0]  b = word[8*a[1:0] +: 8];
    wire [15:0] h = word[16*a[1] +: 16];

    always @(*)
        case (funct3)
            3'b000:  rd = {{24{b[7]}}, b};     
            3'b001:  rd = {{16{h[15]}}, h};   
            3'b100:  rd = {24'b0, b};        
            3'b101:  rd = {16'b0, h};         
            default: rd = word;              
        endcase

    always @(posedge CLK)
        if (we)
            case (funct3)
                3'b000:  RAM[a[31:2]][8*a[1:0] +: 8] <= wd[7:0];    // sb
                3'b001:  RAM[a[31:2]][16*a[1] +: 16] <= wd[15:0];   // sh
                default: RAM[a[31:2]] <= wd;                        // sw
            endcase
endmodule