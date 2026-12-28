
# P8 — 8-bit Single-Cycle Processor

P8 is a custom-designed 8-bit processor built using Verilog HDL.

The project explores computer architecture and digital hardware design through the implementation of a small instruction set, datapath, control unit, register file, ALU and memory system.

## Architecture

| Component | Specification |
|---|---|
| Data width | 8 bits |
| Instruction width | 16 bits |
| General-purpose registers | 8 |
| Instruction memory | 256 × 16 bits |
| Data memory | 256 × 8 bits |
| Architecture | Harvard |
| Execution | Single-cycle |
| Control | Hardwired |

R0 is hardwired to zero. Arithmetic uses 8-bit wraparound.

## Instruction Set

| Instruction | Description |
|---|---|
| ADD | Addition |
| SUB | Subtraction |
| ADDI | Add immediate |
| AND | Bitwise AND |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| NOT | Bitwise NOT |
| SHL | Logical left shift |
| SHR | Logical right shift |
| MOVI | Move immediate |
| LOAD | Load from memory |
| STORE | Store to memory |
| BEQ | Branch if equal |
| BNE | Branch if not equal |
| JMP | Unconditional jump |
| HALT | Halt execution |

## Project Structure

- `rtl/` — Processor hardware modules
- `testbench/` — Verilog simulation testbenches
- `programs/` — Machine-code programs
- `docs/` — Architecture and datapath documentation
- `simulation/` — Simulation output directory

## Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Simulation

Compile the processor:

```bash
iverilog -o simulation/p8_cpu.vvp rtl/*.v testbench/p8_top_tb.v
```

Run:

```bash
vvp simulation/p8_cpu.vvp
```

Run commands from the project root because instruction memory loads `programs/program.hex` using a relative path.

## Verification

The current prototype has demonstrated:

- Register operations
- Arithmetic and logical operations
- LOAD and STORE
- BEQ and BNE
- JMP
- Backward branching and loops
- HALT

Further instruction-level and boundary-condition verification remains ongoing.

## Future Improvements

- Comprehensive self-checking ISA regression suite
- GTKWave execution analysis
- Expanded edge-case testing
- FPGA implementation
- Performance and timing analysis
