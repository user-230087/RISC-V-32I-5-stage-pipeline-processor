`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 11:34:48
// Design Name: 
// Module Name: fpga_top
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


module fpga_top(
    input  clk,        // 100 MHz board clock
    input  rst,        // BTN0, active high
    output tx_line
);
    wire cpu_clk, locked;

    clk_wiz_0 clkgen(.clk_in1(clk), .reset(1'b0), .clk_out1(cpu_clk), .locked(locked));

    // Synchronize the reset to the CPU clock
    reg [1:0] rst_sync = 2'b11;
    always @(posedge cpu_clk) rst_sync <= {rst_sync[0], rst | ~locked};
    wire reset = rst_sync[1];

    wire tx_start, tx_busy;
    wire [7:0] tx_data;

    pipeline_top cpu(.CLK(cpu_clk), .reset(reset), .WriteData(), .DataAddr(), .MemWrite(),
            .tx_busy(tx_busy), .tx_start(tx_start), .tx_data(tx_data));

    uart_tx #(.CYCLES(434)) tx(.clk(cpu_clk), .tx_start(tx_start), .tx_data(tx_data),
                               .tx_line(tx_line), .tx_done(), .busy(tx_busy));
endmodule
