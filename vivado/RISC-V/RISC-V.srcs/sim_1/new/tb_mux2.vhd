----------------------------------------------------------------------------------
-- Testbench: tb_mux2
-- Description: Unit testbench for generic 2-to-1 Multiplexer
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux2 is
end tb_mux2;

architecture Behavioral of tb_mux2 is
    signal d0, d1, y : std_logic_vector(31 downto 0);
    signal sel       : std_logic;
begin
    UUT: entity work.mux2
        generic map (WIDTH => 32)
        port map (d0 => d0, d1 => d1, sel => sel, y => y);

    process
    begin
        d0 <= x"AAAAAAAA";
        d1 <= x"55555555";

        sel <= '0';
        wait for 10 ns;
        assert y = x"AAAAAAAA" report "Mux2 sel=0 failed" severity error;

        sel <= '1';
        wait for 10 ns;
        assert y = x"55555555" report "Mux2 sel=1 failed" severity error;

        report "tb_mux2 PASSED!" severity note;
        wait;
    end process;
end Behavioral;
