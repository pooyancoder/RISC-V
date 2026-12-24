----------------------------------------------------------------------------------
-- Testbench: tb_alu
-- Description: Unit testbench for 32-bit ALU with automatic assert checks
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu is
end tb_alu;

architecture Behavioral of tb_alu is
    signal a, b, result : std_logic_vector(31 downto 0);
    signal alu_ctrl     : std_logic_vector(2 downto 0);
    signal zero         : std_logic;
begin
    UUT: entity work.alu
        port map (
            a        => a,
            b        => b,
            alu_ctrl => alu_ctrl,
            result   => result,
            zero     => zero
        );

    process
    begin
        -- Test ADD: 15 + (-5) = 10
        a <= std_logic_vector(to_signed(15, 32));
        b <= std_logic_vector(to_signed(-5, 32));
        alu_ctrl <= "000";
        wait for 10 ns;
        assert result = std_logic_vector(to_signed(10, 32)) report "ALU ADD failed" severity error;
        assert zero = '0' report "ALU ADD zero flag failed" severity error;

        -- Test SUB equal: 20 - 20 = 0 (zero = '1')
        a <= std_logic_vector(to_signed(20, 32));
        b <= std_logic_vector(to_signed(20, 32));
        alu_ctrl <= "001";
        wait for 10 ns;
        assert result = x"00000000" report "ALU SUB failed" severity error;
        assert zero = '1' report "ALU SUB zero flag failed" severity error;

        -- Test AND: 0xFF00FF00 & 0x0F0F0F0F = 0x0F000F00
        a <= x"FF00FF00";
        b <= x"0F0F0F0F";
        alu_ctrl <= "010";
        wait for 10 ns;
        assert result = x"0F000F00" report "ALU AND failed" severity error;

        -- Test OR: 0xF0000000 | 0x0000000F = 0xF000000F
        a <= x"F0000000";
        b <= x"0000000F";
        alu_ctrl <= "011";
        wait for 10 ns;
        assert result = x"F000000F" report "ALU OR failed" severity error;

        -- Test SLT signed: -3 < 5 => 1
        a <= std_logic_vector(to_signed(-3, 32));
        b <= std_logic_vector(to_signed(5, 32));
        alu_ctrl <= "100";
        wait for 10 ns;
        assert result = x"00000001" report "ALU SLT (-3 < 5) failed" severity error;

        -- Test SLT signed: 5 < -3 => 0
        a <= std_logic_vector(to_signed(5, 32));
        b <= std_logic_vector(to_signed(-3, 32));
        alu_ctrl <= "100";
        wait for 10 ns;
        assert result = x"00000000" report "ALU SLT (5 < -3) failed" severity error;

        report "tb_alu PASSED!" severity note;
        wait;
    end process;
end Behavioral;
