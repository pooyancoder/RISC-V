----------------------------------------------------------------------------------
-- Testbench: tb_data_mem
-- Description: Unit testbench for Data Memory
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_data_mem is
end tb_data_mem;

architecture Behavioral of tb_data_mem is
    signal clk        : std_logic := '0';
    signal rst        : std_logic := '0';
    signal mem_read   : std_logic := '0';
    signal mem_write  : std_logic := '0';
    signal addr       : std_logic_vector(31 downto 0) := (others => '0');
    signal write_data : std_logic_vector(31 downto 0) := (others => '0');
    signal read_data  : std_logic_vector(31 downto 0);
begin
    UUT: entity work.data_mem
        port map (
            clk        => clk,
            rst        => rst,
            mem_read   => mem_read,
            mem_write  => mem_write,
            addr       => addr,
            write_data => write_data,
            read_data  => read_data
        );

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1';
        wait for 10 ns;
        rst <= '0';

        -- Write 0xDEADBEEF to address 4
        addr <= x"00000004";
        write_data <= x"DEADBEEF";
        mem_write <= '1';
        wait for 10 ns;
        mem_write <= '0';

        -- Read back when mem_read = '1'
        mem_read <= '1';
        wait for 5 ns;
        assert read_data = x"DEADBEEF" report "Data Memory read/write failed" severity error;

        -- When mem_read = '0', output should be 0
        mem_read <= '0';
        wait for 5 ns;
        assert read_data = x"00000000" report "Data Memory mem_read=0 check failed" severity error;

        report "tb_data_mem PASSED!" severity note;
        wait;
    end process;
end Behavioral;
