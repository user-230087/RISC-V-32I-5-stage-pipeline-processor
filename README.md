# RV32I Processor in Verilog

This repository contains two implementations of the RISC-V RV32I base integer instruction set written in Verilog: a single cycle processor and a 5 stage pipelined processor. Both can be simulated, and both have a top module for the Digilent Arty A7-100T board that sends program output to a PC over UART.

## Board level design

![Board level schematic](diagram/Final_diagram.png)

This is the schematic of `fpga_top` with the pipelined processor.

| Block | Function |
|---|---|
| `clkgen` | Clocking Wizard that derives the 50 MHz processor clock from the 100 MHz board clock |
| `rst_sync` | two flip-flops that synchronize the reset; the processor is held in reset while BTN0 is pressed or the clock is not locked |
| `cpu` | the processor with its instruction and data memory |
| `tx` | UART transmitter; the processor starts it with `tx_start` and `tx_data`, and reads `busy` back through `tx_busy` |

The single cycle version has the same structure, with `top` in place of `pipeline_top`.

## Supported instructions

| Group | Instructions |
|---|---|
| Register arithmetic | add, sub, sll, slt, sltu, xor, srl, sra, or, and |
| Immediate arithmetic | addi, slti, sltiu, xori, ori, andi, slli, srli, srai |
| Loads | lb, lh, lw, lbu, lhu |
| Stores | sb, sh, sw |
| Branches | beq, bne, blt, bge, bltu, bgeu |
| Jumps | jal, jalr |
| Upper immediate | lui, auipc |
| System | fence, ecall, ebreak (executed as no operation) |

### Instruction formats and encodings

![RV32I instruction formats and encodings](diagram/instruction_set.png)

## Repository layout

```
5-stage-pipelined/        EX.v, ID.v, IF.v, MEM.v, hazard.v, pipeline_design.v
FPGA/
    pipelined/            fpga_top.v, uart_tx.v
    single_cycle/         fpga_top.v, uart_tx.v
Single_cycle/
    memory/               dmem.v, imem.v
    src/                  processor modules
    test instructions/    riscvinstructions.mem
    testbench/            top_tb.v
diagram/                  schematic and instruction set reference
scripts/                  uart_read.py
```

The pipelined processor reuses the basic blocks in `Single_cycle/src` and the memories in `Single_cycle/memory`.

## Single cycle processor

Every instruction completes in one clock cycle. `riscvsingle.v` connects the controller and the datapath, and `top.v` adds the instruction memory, the data memory and the UART address decoding.

## 5 stage pipelined processor

The stages are fetch, decode, execute, memory and write back.

| File | Purpose |
|---|---|
| `ID.v` | register between fetch and decode |
| `IF.v` | register between decode and execute |
| `EX.v` | register between execute and memory |
| `MEM.v` | register between memory and write back |
| `hazard.v` | forwarding, stall and flush control |
| `pipeline_design.v` | the processor core |

Note that each register module is named after the stage that comes before it.

Hazards are handled as follows:

* Results in the memory and write back stages are forwarded to the execute stage.
* A value being written back is also passed directly to the decode stage in the same cycle.
* A load followed immediately by an instruction that uses its value stalls the pipeline for one cycle.
* Branches and jumps are resolved in the execute stage. When one is taken, the two instructions behind it are flushed.

## Memory map

| Address | Access | Function |
|---|---|---|
| `0x00000000` onwards | read and write | data memory, 256 bytes |
| `0x10000000` | write | send the low byte over UART |
| `0x10000004` | read | bit 0 is 1 while the UART is busy |

Instruction memory is separate from data memory and holds 1024 instructions (4 KB). It is loaded from `riscvinstructions.mem` using `$readmemh`.

## Simulation

1. Create a Vivado project for the part `xc7a100tcsg324-1`.
2. Add the files from `Single_cycle/src` and `Single_cycle/memory`. `imem.v` is present in both folders, so add only one copy.
3. Add `Single_cycle/testbench/top_tb.v` as a simulation source and set it as the simulation top. The module inside is named `rv32i_tb`.
4. Run the behavioural simulation.

The testbench is self checking. It expects a test program that writes its result to address 252, where 0 prints `ALL PASS` and any other value is the number of the failed check. The included `riscvinstructions.mem` prints `Hi` over UART and does not write to that address.

## Running on the Arty A7-100T

1. Add the design files as above, together with `fpga_top.v` and `uart_tx.v` from the matching folder inside `FPGA`.
2. In the IP Catalog, create a Clocking Wizard named `clk_wiz_0` with a 100 MHz input, a 50 MHz output, and the `reset` and `locked` ports enabled.
3. Add a constraints file with the following contents. The Clocking Wizard already defines the input clock.

```
set_property -dict {PACKAGE_PIN E3  IOSTANDARD LVCMOS33} [get_ports clk]
set_property -dict {PACKAGE_PIN D9  IOSTANDARD LVCMOS33} [get_ports rst]
set_property -dict {PACKAGE_PIN D10 IOSTANDARD LVCMOS33} [get_ports tx_line]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
```

4. Add `riscvinstructions.mem` to the project, set `fpga_top` as the top module and generate the bitstream.
5. Program the board and open the serial port at 115200 baud, for example:

```
python -m serial.tools.miniterm COM9 115200
```

6. Press BTN0 to reset the processor. The included program prints `Hi`.

This has been tested on an Arty A7-100T board, which printed `Hi` over UART. Instead of miniterm, the script in `scripts` can be used (it needs `pyserial`):

```
pip install pyserial
python scripts/uart_read.py COM9
```

## Writing your own programs

Place one 32 bit instruction in hexadecimal on each line of `riscvinstructions.mem`. Before sending a byte, read `0x10000004` until it returns 0, then write the byte to `0x10000000`. End the program with a jump to itself (`0000006F`). The bitstream has to be rebuilt whenever the program changes.

## Limitations

* No multiply or divide, control and status registers, or interrupts.
* Halfword and word accesses must be aligned.
* `ecall` and `ebreak` do not trap.
* Programs are fixed at build time; there is no loader yet.

## Reference

The single cycle design follows the approach in Digital Design and Computer Architecture: RISC-V Edition by Sarah Harris and David Harris.
