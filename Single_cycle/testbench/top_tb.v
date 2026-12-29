`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.07.2025 17:30:40
// Design Name: 
// Module Name: top_tb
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



module rv32i_tb;
    reg clk = 0, reset = 1;
    wire [31:0] WriteData, DataAddr;
    wire MemWrite;

    top dut(clk, reset, WriteData, DataAddr, MemWrite, 1'b0, , );
    always #5 clk = ~clk;

    initial begin
        #1 $readmemh("riscvinstructions.mem", dut.imem.RAM); 
        #21 reset = 0;
    end

    always @(negedge clk)
        if (MemWrite && DataAddr === 252) begin         
            if (WriteData === 0) $display("ALL PASS");
            else                 $display("FAIL at check %0d", WriteData);
            $stop;
        end
endmodule
