----------------------------------------------------------------------------------
-- Testbench: tb_adder
-- Description: Unit testbench for 32-bit Adder
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_adder is
end tb_adder;

architecture Behavioral of tb_adder is
    signal a, b, y : std_logic_vector(31 downto 0);
begin
    UUT: entity work.adder
        port map (a => a, b => b, y => y);

    process
    begin
        a <= x"00000010";
        b <= x"00000004";
        wait for 10 ns;
        assert y = x"00000014" report "Adder PC+4 failed" severity error;

        -- Negative offset (two's complement): 0x3C + (-12) = 0x30
        a <= x"0000003C";
        b <= std_logic_vector(to_signed(-12, 32));
        wait for 10 ns;
        assert y = x"00000030" report "Adder negative offset failed" severity error;

        report "tb_adder PASSED!" severity note;
        wait;
    end process;
end Behavioral;
