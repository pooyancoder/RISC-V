----------------------------------------------------------------------------------
-- Testbench: tb_reg_file
-- Description: Unit testbench for 32x32 Register File (verifies x0 hardwired to 0)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_reg_file is
end tb_reg_file;

architecture Behavioral of tb_reg_file is
    signal clk, rst, reg_write : std_logic := '0';
    signal ra1, ra2, wa        : std_logic_vector(4 downto 0) := (others => '0');
    signal wd, rd1, rd2        : std_logic_vector(31 downto 0) := (others => '0');
begin
    UUT: entity work.reg_file
        port map (
            clk       => clk,
            rst       => rst,
            reg_write => reg_write,
            ra1       => ra1,
            ra2       => ra2,
            wa        => wa,
            wd        => wd,
            rd1       => rd1,
            rd2       => rd2
        );

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1';
        wait for 10 ns;
        rst <= '0';

        -- Attempt to write 0x12345678 to x0 -> must remain 0
        wa <= "00000";
        wd <= x"12345678";
        reg_write <= '1';
        wait for 10 ns;

        ra1 <= "00000";
        wait for 2 ns;
        assert rd1 = x"00000000" report "x0 was overwritten!" severity error;

        -- Write 0xCAFEBABE to x5
        wa <= "00101";
        wd <= x"CAFEBABE";
        reg_write <= '1';
        wait for 10 ns;

        reg_write <= '0';
        ra1 <= "00101";
        ra2 <= "00000";
        wait for 2 ns;
        assert rd1 = x"CAFEBABE" report "Register x5 write/read failed" severity error;
        assert rd2 = x"00000000" report "Register x0 read failed" severity error;

        report "tb_reg_file PASSED!" severity note;
        wait;
    end process;
end Behavioral;
