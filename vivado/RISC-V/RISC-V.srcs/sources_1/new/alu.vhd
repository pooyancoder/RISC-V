----------------------------------------------------------------------------------
-- Module Name: alu - Behavioral
-- Description: 32-bit ALU supporting ADD, SUB, AND, OR, SLT and Zero flag
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        a        : in  std_logic_vector(31 downto 0);
        b        : in  std_logic_vector(31 downto 0);
        alu_ctrl : in  std_logic_vector(2 downto 0);
        result   : out std_logic_vector(31 downto 0);
        zero     : out std_logic
    );
end alu;

architecture Behavioral of alu is
    constant ALU_ADD : std_logic_vector(2 downto 0) := "000";
    constant ALU_SUB : std_logic_vector(2 downto 0) := "001";
    constant ALU_AND : std_logic_vector(2 downto 0) := "010";
    constant ALU_OR  : std_logic_vector(2 downto 0) := "011";
    constant ALU_SLT : std_logic_vector(2 downto 0) := "100";

    signal res_i : std_logic_vector(31 downto 0);
begin
    process(a, b, alu_ctrl)
    begin
        case alu_ctrl is
            when ALU_ADD =>
                res_i <= std_logic_vector(signed(a) + signed(b));

            when ALU_SUB =>
                res_i <= std_logic_vector(signed(a) - signed(b));

            when ALU_AND =>
                res_i <= a and b;

            when ALU_OR =>
                res_i <= a or b;

            when ALU_SLT =>
                if signed(a) < signed(b) then
                    res_i <= x"00000001";
                else
                    res_i <= x"00000000";
                end if;

            when others =>
                res_i <= (others => '0');
        end case;
    end process;

    result <= res_i;
    zero   <= '1' when res_i = x"00000000" else '0';
end Behavioral;
