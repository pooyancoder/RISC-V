----------------------------------------------------------------------------------
-- Testbench: tb_instr_mem
-- Description: Unit testbench for Instruction Memory
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_instr_mem is
end tb_instr_mem;

architecture Behavioral of tb_instr_mem is
    signal addr  : std_logic_vector(31 downto 0);
    signal instr : std_logic_vector(31 downto 0);
begin
    UUT: entity work.instr_mem
        port map (
            addr  => addr,
            instr => instr
        );

    process
    begin
        addr <= x"00000000";
        wait for 10 ns;
        assert instr = x"00500093" report "IMEM addr 0x00 failed" severity error;

        addr <= x"00000004";
        wait for 10 ns;
        assert instr = x"FFD00113" report "IMEM addr 0x04 failed" severity error;

        addr <= x"00000020";
        wait for 10 ns;
        assert instr = x"00602223" report "IMEM addr 0x20 failed" severity error;

        report "tb_instr_mem PASSED!" severity note;
        wait;
    end process;
end Behavioral;
