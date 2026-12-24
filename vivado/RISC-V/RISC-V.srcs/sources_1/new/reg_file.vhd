----------------------------------------------------------------------------------
-- Module Name: reg_file - Behavioral
-- Description: 32 x 32-bit Register File (x0 hardwired to zero)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_file is
    Port (
        clk       : in  std_logic;
        rst       : in  std_logic;
        reg_write : in  std_logic;
        ra1       : in  std_logic_vector(4 downto 0);
        ra2       : in  std_logic_vector(4 downto 0);
        wa        : in  std_logic_vector(4 downto 0);
        wd        : in  std_logic_vector(31 downto 0);
        rd1       : out std_logic_vector(31 downto 0);
        rd2       : out std_logic_vector(31 downto 0)
    );
end reg_file;

architecture Behavioral of reg_file is
    type reg_array_t is array (0 to 31) of std_logic_vector(31 downto 0);
    signal regs : reg_array_t := (others => (others => '0'));
begin
    -- Synchronous write on rising clock edge (x0 is never written)
    process(clk, rst)
    begin
        if rst = '1' then
            regs <= (others => (others => '0'));
        elsif rising_edge(clk) then
            if reg_write = '1' and wa /= "00000" then
                regs(to_integer(unsigned(wa))) <= wd;
            end if;
        end if;
    end process;

    -- Combinational read (x0 always returns 0)
    rd1 <= (others => '0') when ra1 = "00000" else regs(to_integer(unsigned(ra1)));
    rd2 <= (others => '0') when ra2 = "00000" else regs(to_integer(unsigned(ra2)));
end Behavioral;
