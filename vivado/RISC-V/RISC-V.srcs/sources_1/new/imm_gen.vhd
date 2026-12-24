----------------------------------------------------------------------------------
-- Module Name: imm_gen - Behavioral
-- Description: Sign-extended Immediate Generator for I, S, and B formats
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity imm_gen is
    Port (
        instr   : in  std_logic_vector(31 downto 0);
        imm_src : in  std_logic_vector(1 downto 0);
        imm_out : out std_logic_vector(31 downto 0)
    );
end imm_gen;

architecture Behavioral of imm_gen is
begin
    process(instr, imm_src)
    begin
        case imm_src is
            when "00" =>
                -- I-type: imm[11:0] = instr[31:20]
                imm_out <= (31 downto 12 => instr(31)) & instr(31 downto 20);

            when "01" =>
                -- S-type: imm[11:5] = instr[31:25], imm[4:0] = instr[11:7]
                imm_out <= (31 downto 12 => instr(31)) & instr(31 downto 25) & instr(11 downto 7);

            when "10" =>
                -- B-type: imm[12|10:5|4:1|11] with imm[0] = '0'
                imm_out <= (31 downto 13 => instr(31)) & instr(31) & instr(7) &
                           instr(30 downto 25) & instr(11 downto 8) & '0';

            when others =>
                imm_out <= (others => '0');
        end case;
    end process;
end Behavioral;
