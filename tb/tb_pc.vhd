----------------------------------------------------------------------------------
-- Testbench: tb_pc
-- Description: Unit testbench for Program Counter
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_pc is
end tb_pc;

architecture Behavioral of tb_pc is
    signal clk     : std_logic := '0';
    signal rst     : std_logic := '0';
    signal pc_next : std_logic_vector(31 downto 0) := (others => '0');
    signal pc_out  : std_logic_vector(31 downto 0);
begin
    UUT: entity work.pc
        port map (
            clk     => clk,
            rst     => rst,
            pc_next => pc_next,
            pc_out  => pc_out
        );

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1';
        wait for 10 ns;
        assert pc_out = x"00000000" report "PC reset failed" severity error;

        rst <= '0';
        pc_next <= x"00000004";
        wait for 10 ns;
        assert pc_out = x"00000004" report "PC update to 4 failed" severity error;

        pc_next <= x"00000010";
        wait for 10 ns;
        assert pc_out = x"00000010" report "PC update to 0x10 failed" severity error;

        report "tb_pc PASSED!" severity note;
        wait;
    end process;
end Behavioral;
