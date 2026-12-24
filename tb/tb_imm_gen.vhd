----------------------------------------------------------------------------------
-- Testbench: tb_imm_gen
-- Description: Unit testbench for Immediate Generator (I, S, B, positive/negative)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_imm_gen is
end tb_imm_gen;

architecture Behavioral of tb_imm_gen is
    signal instr   : std_logic_vector(31 downto 0);
    signal imm_src : std_logic_vector(1 downto 0);
    signal imm_out : std_logic_vector(31 downto 0);
begin
    UUT: entity work.imm_gen
        port map (
            instr   => instr,
            imm_src => imm_src,
            imm_out => imm_out
        );

    process
    begin
        -- I-type positive: addi x1, x0, 5 -> 0x00500093
        instr <= x"00500093";
        imm_src <= "00";
        wait for 10 ns;
        assert imm_out = std_logic_vector(to_signed(5, 32)) report "ImmGen I-type (+5) failed" severity error;

        -- I-type negative: addi x2, x0, -3 -> 0xFFD00113
        instr <= x"FFD00113";
        imm_src <= "00";
        wait for 10 ns;
        assert imm_out = std_logic_vector(to_signed(-3, 32)) report "ImmGen I-type (-3) failed" severity error;

        -- S-type positive: sw x6, 4(x0) -> 0x00602223
        instr <= x"00602223";
        imm_src <= "01";
        wait for 10 ns;
        assert imm_out = std_logic_vector(to_signed(4, 32)) report "ImmGen S-type (+4) failed" severity error;

        -- B-type positive: beq x9, x0, +16 -> 0x00048863
        instr <= x"00048863";
        imm_src <= "10";
        wait for 10 ns;
        assert imm_out = std_logic_vector(to_signed(16, 32)) report "ImmGen B-type (+16) failed" severity error;

        -- B-type negative: beq x0, x0, -12 -> 0xFE000AE3
        instr <= x"FE000AE3";
        imm_src <= "10";
        wait for 10 ns;
        assert imm_out = std_logic_vector(to_signed(-12, 32)) report "ImmGen B-type (-12) failed" severity error;

        report "tb_imm_gen PASSED!" severity note;
        wait;
    end process;
end Behavioral;
