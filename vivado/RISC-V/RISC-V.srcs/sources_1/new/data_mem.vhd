----------------------------------------------------------------------------------
-- Module Name: data_mem - Behavioral
-- Description: Array-based Data Memory (256 x 32-bit words)
--              Synchronous write, combinational read for single-cycle lw.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity data_mem is
    Port (
        clk        : in  std_logic;
        rst        : in  std_logic;
        mem_read   : in  std_logic;
        mem_write  : in  std_logic;
        addr       : in  std_logic_vector(31 downto 0);
        write_data : in  std_logic_vector(31 downto 0);
        read_data  : out std_logic_vector(31 downto 0)
    );
end data_mem;

architecture Behavioral of data_mem is
    type mem_array_t is array (0 to 255) of std_logic_vector(31 downto 0);
    signal mem : mem_array_t := (others => (others => '0'));
begin
    -- Synchronous write on rising clock edge
    process(clk, rst)
    begin
        if rst = '1' then
            mem <= (others => (others => '0'));
        elsif rising_edge(clk) then
            if mem_write = '1' then
                mem(to_integer(unsigned(addr(9 downto 2)))) <= write_data;
            end if;
        end if;
    end process;

    -- Combinational read when mem_read is active
    read_data <= mem(to_integer(unsigned(addr(9 downto 2)))) when mem_read = '1' else (others => '0');
end Behavioral;
