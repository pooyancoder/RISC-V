# Project Status — V-RISC (Project 2: RV32I Subset Core)

> پیگیری لحظه‌ای وضعیت پیاده‌سازی، شبیه‌سازی و مستندسازی پروژه ۲ (هسته پردازنده RISC-V).

## 1. Setup & Infrastructure
- [x] Folder structure (`src/`, `tb/`, `asm/`, `docs/`, `vivado/`)
- [x] Vivado project created (`vivado/RISC-V/RISC-V.xpr`)
- [x] `README.md` & `.gitignore` configured
- [ ] Git repository initialized & pushed to GitHub

## 2. Core Modules (`src/`)
- [ ] **PC** (Program Counter)
- [ ] **Instruction Memory** (array-based)
- [ ] **Decoder / Control Unit** (R, I, S, B formats)
- [ ] **Immediate Generator** (sign-extension for I, S, B)
- [ ] **Register File** (32 x 32-bit, `x0` hardwired to `0`)
- [ ] **ALU** (`add`, `sub`, `and`, `or`, `slt`, zero flag)
- [ ] **Data Memory** (array-based, `lw` / `sw`)
- [ ] **Top-Level Core** (structural `port map` datapath + control)

## 3. Unit Testbenches (`tb/`)
- [ ] `tb_pc`
- [ ] `tb_imem`
- [ ] `tb_control`
- [ ] `tb_imm_gen`
- [ ] `tb_regfile` (includes writing to `x0` check)
- [ ] `tb_alu`
- [ ] `tb_dmem`

## 4. Integration & Required Test Scenarios
- [ ] Sample assembly program converted to machine code (`asm/`)
- [ ] Top-level Testbench with automatic `assert` checks
- [ ] Scenario 1: All supported instructions (`add`, `sub`, `and`, `or`, `slt`, `addi`, `lw`, `sw`, `beq`)
- [ ] Scenario 2: Negative immediate values (sign extension)
- [ ] Scenario 3: Writing to `x0` (verify `x0` remains `0`)
- [ ] Scenario 4: Loop execution using `beq`

## 5. Documentation & Deliverables (`docs/`)
- [ ] Simulation waveform screenshots for every scenario
- [ ] Final report explaining architecture, modules, and waveform results
- [ ] Final synthesis check (confirm synthesizability, no `wait for` in `src/`)
