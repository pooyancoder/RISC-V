----------------------------------------------------------------------------------
-- Module Name: adder - Behavioral
-- Description: 32-bit combinational adder (used for PC+4 and PC+imm)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adder is
    Port (
        a : in  std_logic_vector(31 downto 0);
        b : in  std_logic_vector(31 downto 0);
        y : out std_logic_vector(31 downto 0)
    );
end adder;

architecture Behavioral of adder is
begin
    y <= std_logic_vector(unsigned(a) + unsigned(b));
end Behavioral;
