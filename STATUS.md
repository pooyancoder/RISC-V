# Project Status — V-RISC (Project 2: RV32I Subset Core)

> پیگیری لحظه‌ای وضعیت پیاده‌سازی، شبیه‌سازی و مستندسازی پروژه ۲ (هسته پردازنده RISC-V).

## 1. Setup & Infrastructure
- [x] Folder structure (`src/`, `tb/`, `asm/`, `docs/`, `vivado/`)
- [x] Vivado project created (`vivado/RISC-V/RISC-V.xpr`)
- [x] `README.md`, `STATUS.md` & `.gitignore` configured
- [ ] Git repository initialized & pushed to GitHub

## 2. Core Modules (`src/` & `RISC-V.srcs/sources_1/new/`)
- [x] **PC** (`pc.vhd`)
- [x] **Adder** (`adder.vhd`)
- [x] **Mux 2:1** (`mux2.vhd`)
- [x] **Instruction Memory** (`instr_mem.vhd`, array-based)
- [x] **Decoder** (`decoder.vhd`, field extractor)
- [x] **Control Unit** (`control_unit.vhd`, Main Decoder)
- [x] **ALU Control** (`alu_control.vhd`, ALU Decoder)
- [x] **Immediate Generator** (`imm_gen.vhd`, sign-extension for I, S, B)
- [x] **Register File** (`reg_file.vhd`, 32 x 32-bit, `x0` hardwired to `0`)
- [x] **ALU** (`alu.vhd`, `add`, `sub`, `and`, `or`, `slt`, `zero` flag)
- [x] **Data Memory** (`data_mem.vhd`, array-based, `lw` / `sw`)
- [x] **Top-Level Core** (`vrisc_top.vhd`, structural `port map`)

## 3. Unit Testbenches (`tb/` & `RISC-V.srcs/sim_1/new/`)
- [x] `tb_pc.vhd`
- [x] `tb_adder.vhd`
- [x] `tb_mux2.vhd`
- [x] `tb_instr_mem.vhd`
- [x] `tb_decoder.vhd`
- [x] `tb_control_unit.vhd`
- [x] `tb_alu_control.vhd`
- [x] `tb_imm_gen.vhd`
- [x] `tb_reg_file.vhd` (includes writing to `x0` check)
- [x] `tb_alu.vhd`
- [x] `tb_data_mem.vhd`

## 4. Integration & Required Test Scenarios
- [x] Sample assembly program & machine code (`asm/test_program.s`)
- [x] Top-level Testbench with automatic `assert` checks (`tb_top.vhd`)
- [x] Scenario 1: All supported instructions (`add`, `sub`, `and`, `or`, `slt`, `addi`, `lw`, `sw`, `beq`)
- [x] Scenario 2: Negative immediate values (sign extension)
- [x] Scenario 3: Writing to `x0` (verify `x0` remains `0`)
- [x] Scenario 4: Loop execution using `beq`

## 5. Verification, Documentation & Deliverables (`docs/`)
- [ ] Run Behavioral Simulation for `tb_top` and unit testbenches in Vivado
- [ ] Save simulation waveform screenshots for every scenario in `docs/`
- [ ] Final report explaining architecture, modules, and waveform results
- [ ] Final synthesis check in Vivado
