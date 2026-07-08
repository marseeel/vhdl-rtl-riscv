# RISC-V RTL CPU Simulation - RV32I (Group 3)

This project implements a behavioral and RTL-level simulation of a RISC-V CPU (RV32I subset) using VHDL. It represents the transition from a pure behavioral model to a structured RTL (Register-Transfer Level) architecture with a split FSM, separate control paths, register file, and execution units.

## Members
- Leopold Kuciński
- Idris Oluwatobi Lawal
- Dominik Wich
- Marcel Pons

## RTL Schematic
Below is the synthesized RTL netlist schematic of the CPU, showing the interconnection of the control units, FSM, instruction decoder, ALU, register file, and memory multiplexers:

![CPU RTL Netlist Schematic](previewnetlist.svg)

---

## Project Structure

- **`cpu.vhd` / `cpu_rtl.vhd`**: Top-level CPU port declarations and structural RTL architecture.
- **`cpu_tb.vhd` / `cpu_tb_arch.vhd`**: Testbench for the CPU.
- **`cpu_test_tle.vhd` / `cpu_test_tle_arch.vhd`**: Top-Level Entity (TLE) linking the CPU, memory model, clock, and testbench.
- **`defs/`**: Package definitions containing global constants and types:
  - `cpu_defs_pack.vhd`: Instruction formats, size definitions, opcodes, and types.
  - `mem_defs_pack.vhd`: Memory operations, sizes, and file paths.
  - `reg_defs_pack.vhd` & `alu_defs_pack.vhd`: Register and ALU control definitions.
- **`fsm/`**: Central multi-cycle Finite State Machine controlling active execution phases (`IF_STATE`, `DE_EX_STATE`, `MEM_STATE`, `RD_STATE`).
- **`decoder/`**: Instruction decoder mapping raw instruction words into specific execution control signals.
- **`control/`**:
  - `pcctrl_rtl.vhd`: Program Counter control, branching logic, and offsets.
  - `operand_mux_rtl.vhd`: Multiplexers selecting immediate or register sources for ALU inputs.
- **`alu/`**: Arithmetic Logic Unit divided into functional sub-blocks:
  - `alu_adder_rtl.vhd`: 32-bit adder/subtractor.
  - `alu_logic_rtl.vhd`: Bitwise operations (AND, OR, XOR).
  - `alu_cmp_rtl.vhd`: Branch comparisons (EQ, NE, LT, GE, unsigned).
  - `alu_shifter_rtl.vhd`: Logical/arithmetic shifting.
- **`reg/`**: Register File (`reg_file_rtl.vhd`) implementing 32 general-purpose 32-bit registers (with `x0` tied to zero) and write demultiplexers.
- **`mem/`**: Byte-addressable RAM model supporting Word, Halfword, and Byte access (signed and unsigned).
- **`instr_cache/`**: Transparent latch storing the fetched instruction stable across execute cycles.
- **`mem_mux/`**: Multiplexer routing data and instruction addresses to the shared memory bus.
- **`components/`**: Standard logical primitives (MUX, AND2, OR2, XOR2, NOT1).
- **`tracer/`**: Diagnostics package for trace outputs and memory dumps.
- **`tests/`**: Individual assembly test cases and running script (`run_tests.sh`).

---

## Getting Started

### Prerequisites
- **GHDL**: Open-source VHDL simulator.
- **Python 3**: For compiling assembly source files.
- **Graphviz & NetlistSVG** (Optional): For generating/viewing the schematics.

### Build and Run
To compile the VHDL model and simulate the default program:
```bash
make cpu
```
This target:
1. Creates a local Python virtual environment to install the assembler.
2. Compiles `program.asm` into the machine code file `program_memory.b`.
3. Analyzes and compiles all RTL VHDL modules into the `work` library.
4. Elaborates and runs the simulation.

### Simulating Custom Assembly
To run a custom assembly file in the simulator:
```bash
make assemble ASM_SRC=path/to/your_program.asm
make cpu
```

---

## Simulation Output
Simulation outputs are written to the `out/` directory:
- `out/mem_dump.txt`: A formatted hexadecimal print of the final system memory contents.
- `out/out.vcd`: Value Change Dump waveform file, which can be viewed using GTKWave.

---

## Testing
To run the automated test suite against the entire instruction set (excluding complex recursion tests during local development):
```bash
bash tests/run_tests.sh
```
This runs each assembly script under `tests/instructions/` and compares the resulting memory state against the expected `.memdump` file.
