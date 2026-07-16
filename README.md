# Custom 4-Bit Processor Design 💻

## Overview
This project involves the design, implementation, and simulation of a custom 4-bit processor from scratch using Verilog HDL. It is a multi-cycle (Fetch-Execute) processor featuring a custom Instruction Set Architecture (ISA), an internal ALU, a Register File, and embedded Instruction Memory.

This project is an excellent demonstration of foundational computer architecture, control path logic, and state-machine-based execution.

## Processor Specifications
* **Data Width:** 4-bit (ALU and Registers)
* **Instruction Width:** 8-bit
* **Registers:** 4 General Purpose Registers (R0, R1, R2, R3)
* **Execution Model:** 2-Cycle (Fetch -> Execute)

## Custom Instruction Set Architecture (ISA)
The 8-bit instruction is decoded as follows:
`[7:4] Opcode` | `[3:2] Destination Register` | `[1:0] Source Register / Immediate`

| Opcode (Binary) | Mnemonic | Operation |
| :---: | :--- | :--- |
| `0000` | **ADD** | `Dest = Dest + Src` |
| `0001` | **SUB** | `Dest = Dest - Src` |
| `0010` | **AND** | `Dest = Dest & Src` |
| `0011` | **OR** | `Dest = Dest \| Src` |
| `0100` | **LDI** | `Dest = 2-bit Immediate Value` |

## Repository Structure
* `/src/cpu_4bit.v` - Main RTL code containing the Datapath, ALU, and Control Unit FSM.
* `/sim/tb_cpu_4bit.v` - Testbench for behavioral simulation and waveform generation.

## Simulation Steps
1. Create a new RTL project in Vivado or ModelSim.
2. Import `cpu_4bit.v` as the design source and `tb_cpu_4bit.v` as the simulation source.
3. Run behavioral simulation.
4. Add `pc`, `ir`, `r0_out`, and `r1_out` to the waveform viewer to observe the instruction execution cycle and register updates step-by-step.