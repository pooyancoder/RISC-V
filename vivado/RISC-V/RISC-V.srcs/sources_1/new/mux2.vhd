----------------------------------------------------------------------------------
-- Module Name: mux2 - Behavioral
-- Description: Generic 2-to-1 Multiplexer
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2 is
    Generic (
        WIDTH : integer := 32
    );
    Port (
        d0  : in  std_logic_vector(WIDTH - 1 downto 0);
        d1  : in  std_logic_vector(WIDTH - 1 downto 0);
        sel : in  std_logic;
        y   : out std_logic_vector(WIDTH - 1 downto 0)
    );
end mux2;

architecture Behavioral of mux2 is
begin
    y <= d1 when sel = '1' else d0;
end Behavioral;
