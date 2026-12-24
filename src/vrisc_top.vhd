----------------------------------------------------------------------------------
-- Module Name: vrisc_top - Structural
-- Description: Top-level Single-Cycle RV32I Subset Processor
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity vrisc_top is
    Port (
        clk            : in  std_logic;
        rst            : in  std_logic;
        -- Observation ports for simulation / verification
        pc_out         : out std_logic_vector(31 downto 0);
        instr_out      : out std_logic_vector(31 downto 0);
        alu_result_out : out std_logic_vector(31 downto 0);
        write_data_out : out std_logic_vector(31 downto 0);
        mem_write_out  : out std_logic;
        reg_write_out  : out std_logic
    );
end vrisc_top;

architecture Structural of vrisc_top is
    -- Program Counter signals
    signal pc_cur, pc_next, pc_plus4, pc_branch : std_logic_vector(31 downto 0);
    signal pc_src : std_logic;

    -- Instruction & Decoder signals
    signal instr  : std_logic_vector(31 downto 0);
    signal opcode : std_logic_vector(6 downto 0);
    signal rd     : std_logic_vector(4 downto 0);
    signal funct3 : std_logic_vector(2 downto 0);
    signal rs1    : std_logic_vector(4 downto 0);
    signal rs2    : std_logic_vector(4 downto 0);
    signal funct7 : std_logic_vector(6 downto 0);

    -- Control signals
    signal reg_write, alu_src, mem_read, mem_write, mem_to_reg, branch : std_logic;
    signal imm_src, alu_op : std_logic_vector(1 downto 0);
    signal alu_ctrl        : std_logic_vector(2 downto 0);

    -- Datapath signals
    signal imm_ext    : std_logic_vector(31 downto 0);
    signal rd1, rd2   : std_logic_vector(31 downto 0);
    signal alu_b      : std_logic_vector(31 downto 0);
    signal alu_res    : std_logic_vector(31 downto 0);
    signal alu_zero   : std_logic;
    signal dmem_rdata : std_logic_vector(31 downto 0);
    signal wb_data    : std_logic_vector(31 downto 0);

    constant CONST_FOUR : std_logic_vector(31 downto 0) := x"00000004";
begin
    -- Program Counter
    U_PC: entity work.pc
        port map (
            clk     => clk,
            rst     => rst,
            pc_next => pc_next,
            pc_out  => pc_cur
        );

    -- PC + 4 Adder
    U_ADDER_PC4: entity work.adder
        port map (
            a => pc_cur,
            b => CONST_FOUR,
            y => pc_plus4
        );

    -- PC + imm Adder (Branch Target)
    U_ADDER_BRANCH: entity work.adder
        port map (
            a => pc_cur,
            b => imm_ext,
            y => pc_branch
        );

    -- Next PC Mux
    pc_src <= branch and alu_zero;

    U_MUX_PC: entity work.mux2
        generic map (WIDTH => 32)
        port map (
            d0  => pc_plus4,
            d1  => pc_branch,
            sel => pc_src,
            y   => pc_next
        );

    -- Instruction Memory
    U_IMEM: entity work.instr_mem
        port map (
            addr  => pc_cur,
            instr => instr
        );

    -- Instruction Field Decoder
    U_DECODER: entity work.decoder
        port map (
            instr  => instr,
            opcode => opcode,
            rd     => rd,
            funct3 => funct3,
            rs1    => rs1,
            rs2    => rs2,
            funct7 => funct7
        );

    -- Main Control Unit
    U_CONTROL: entity work.control_unit
        port map (
            opcode     => opcode,
            reg_write  => reg_write,
            alu_src    => alu_src,
            mem_read   => mem_read,
            mem_write  => mem_write,
            mem_to_reg => mem_to_reg,
            branch     => branch,
            imm_src    => imm_src,
            alu_op     => alu_op
        );

    -- ALU Control Decoder
    U_ALU_CONTROL: entity work.alu_control
        port map (
            alu_op   => alu_op,
            funct3   => funct3,
            funct7   => funct7,
            alu_ctrl => alu_ctrl
        );

    -- Immediate Generator
    U_IMM_GEN: entity work.imm_gen
        port map (
            instr   => instr,
            imm_src => imm_src,
            imm_out => imm_ext
        );

    -- Register File
    U_REG_FILE: entity work.reg_file
        port map (
            clk       => clk,
            rst       => rst,
            reg_write => reg_write,
            ra1       => rs1,
            ra2       => rs2,
            wa        => rd,
            wd        => wb_data,
            rd1       => rd1,
            rd2       => rd2
        );

    -- ALU Operand B Mux
    U_MUX_ALU_B: entity work.mux2
        generic map (WIDTH => 32)
        port map (
            d0  => rd2,
            d1  => imm_ext,
            sel => alu_src,
            y   => alu_b
        );

    -- ALU
    U_ALU: entity work.alu
        port map (
            a        => rd1,
            b        => alu_b,
            alu_ctrl => alu_ctrl,
            result   => alu_res,
            zero     => alu_zero
        );

    -- Data Memory
    U_DMEM: entity work.data_mem
        port map (
            clk        => clk,
            rst        => rst,
            mem_read   => mem_read,
            mem_write  => mem_write,
            addr       => alu_res,
            write_data => rd2,
            read_data  => dmem_rdata
        );

    -- Write-Back Mux
    U_MUX_WB: entity work.mux2
        generic map (WIDTH => 32)
        port map (
            d0  => alu_res,
            d1  => dmem_rdata,
            sel => mem_to_reg,
            y   => wb_data
        );

    -- Debug / Observation outputs
    pc_out         <= pc_cur;
    instr_out      <= instr;
    alu_result_out <= alu_res;
    write_data_out <= rd2;
    mem_write_out  <= mem_write;
    reg_write_out  <= reg_write;
end Structural;
