----------------------------------------------------------------------------------
-- Module Name: instr_mem - Behavioral
-- Description: Array-based Instruction Memory (256 x 32-bit words)
--              Preloaded with the sample RV32I verification program.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instr_mem is
    Port (
        addr  : in  std_logic_vector(31 downto 0);
        instr : out std_logic_vector(31 downto 0)
    );
end instr_mem;

architecture Behavioral of instr_mem is
    type mem_array_t is array (0 to 255) of std_logic_vector(31 downto 0);

    -- Sample RV32I program testing all 9 instructions, negative imm, x0 write, and beq loop
    constant ROM : mem_array_t := (
        0  => x"00500093", -- 0x00: addi x1, x0, 5        (x1 = 5)
        1  => x"FFD00113", -- 0x04: addi x2, x0, -3       (x2 = -3, negative imm)
        2  => x"00A08013", -- 0x08: addi x0, x1, 10       (attempt write to x0 -> must stay 0)
        3  => x"002081B3", -- 0x0C: add  x3, x1, x2       (x3 = 5 + (-3) = 2)
        4  => x"40208233", -- 0x10: sub  x4, x1, x2       (x4 = 5 - (-3) = 8)
        5  => x"0040F2B3", -- 0x14: and  x5, x1, x4       (x5 = 5 & 8 = 0)
        6  => x"0040E333", -- 0x18: or   x6, x1, x4       (x6 = 5 | 8 = 13)
        7  => x"001123B3", -- 0x1C: slt  x7, x2, x1       (x7 = (-3 < 5) = 1)
        8  => x"00602223", -- 0x20: sw   x6, 4(x0)        (DMEM[4] = 13)
        9  => x"00402403", -- 0x24: lw   x8, 4(x0)        (x8 = 13)
        10 => x"00300493", -- 0x28: addi x9, x0, 3        (loop counter x9 = 3)
        11 => x"00000513", -- 0x2C: addi x10, x0, 0       (accumulator x10 = 0)
        12 => x"00048863", -- 0x30: beq  x9, x0, +16      (if x9 == 0 -> 0x40)
        13 => x"00950533", -- 0x34: add  x10, x10, x9     (x10 += x9)
        14 => x"FFF48493", -- 0x38: addi x9, x9, -1       (x9 -= 1, negative imm)
        15 => x"FE000AE3", -- 0x3C: beq  x0, x0, -12      (jump back to 0x30)
        16 => x"00A02423", -- 0x40: sw   x10, 8(x0)       (DMEM[8] = 6)
        17 => x"00000063", -- 0x44: beq  x0, x0, 0        (halt loop)
        others => x"00000013" -- nop (addi x0, x0, 0)
    );
begin
    -- Word-aligned combinational read
    instr <= ROM(to_integer(unsigned(addr(9 downto 2))));
end Behavioral;
