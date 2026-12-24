----------------------------------------------------------------------------------
-- Module Name: pc - Behavioral
-- Description: 32-bit Program Counter for RV32I Single-Cycle Core
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pc is
    Port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        pc_next : in  std_logic_vector(31 downto 0);
        pc_out  : out std_logic_vector(31 downto 0)
    );
end pc;

architecture Behavioral of pc is
    signal pc_reg : std_logic_vector(31 downto 0) := (others => '0');
begin
    process(clk, rst)
    begin
        if rst = '1' then
            pc_reg <= (others => '0');
        elsif rising_edge(clk) then
            pc_reg <= pc_next;
        end if;
    end process;

    pc_out <= pc_reg;
end Behavioral;
