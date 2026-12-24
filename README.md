# V-RISC: RV32I Subset Core

A from-scratch VHDL implementation of a subset of the RISC-V RV32I
architecture. Course final project (Project 2), Digital Systems.

## Supported Instructions

| Format | Instructions           |
|--------|------------------------|
| R      | `add`, `sub`, `and`, `or`, `slt` |
| I      | `addi`, `lw`           |
| S      | `sw`                   |
| B      | `beq`                  |

## Features

- 32 x 32-bit register file (`x0` hardwired to zero)
- Sign-extended immediate generator (I, S, B formats)
- Instruction memory and data memory (array-based, synthesizable)
- Control unit, PC, and ALU
- All modules written from scratch in synthesizable VHDL (no IP cores or prebuilt templates)

## Repository Structure

| Folder / File | Content |
|---------------|---------|
| `src/`        | Synthesizable VHDL design files |
| `tb/`         | Testbenches (one per module + top-level with `assert`) |
| `asm/`        | Sample assembly program and machine code |
| `docs/`       | Report, waveform screenshots, and `VHDL_Projects.pdf` |
| `vivado/`     | Vivado project (`vivado/RISC-V/RISC-V.xpr`) |
| `STATUS.md`   | Live project progress and checklist |

## Tools

- Vivado (VHDL-2008)
- Simulator: Vivado `xsim`

## How to Run

1. Clone the repository.
2. Open `vivado/RISC-V/RISC-V.xpr` in Vivado.
3. Ensure design sources (`src/`) and simulation sources (`tb/`) are added to the project.
4. Set the top-level testbench as simulation top and click **Run Simulation**.

## Status

See [STATUS.md](STATUS.md).

## Team

- پویان محسنیان (Pooyan Mohsenian)
- محمد جواد هادی زاده (Mohammad Javad Hadizadeh)
- اریا رضوی (Aria Razavi)
