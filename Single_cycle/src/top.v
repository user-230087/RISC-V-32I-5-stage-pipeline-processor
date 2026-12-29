`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.07.2025 16:43:50
// Design Name: 
// Module Name: top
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


module top(
input CLK, reset,
output [31:0] WriteData, DataAddr,
output MemWrite,
input tx_busy, 
output tx_start,
output [7:0] tx_data
    );
    
    wire [31:0] PC, Instr, ReadData, MemData;
    
    wire sel_tx = (DataAddr == 32'h10000000); 
    wire sel_status = (DataAddr == 32'h10000004);
    
    assign tx_start = MemWrite & sel_tx; 
    assign tx_data = WriteData[7:0];
    assign ReadData = sel_status ? {31'b0, tx_busy} : MemData; 
    
    riscvsingle riscv(CLK, reset, PC, Instr, MemWrite, DataAddr, WriteData, ReadData);
    imem imem(PC, Instr);
    dmem dmem(CLK, MemWrite & ~sel_tx, Instr[14:12], DataAddr, WriteData, MemData);
endmodule
