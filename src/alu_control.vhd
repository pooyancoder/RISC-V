----------------------------------------------------------------------------------
-- Module Name: alu_control - Behavioral
-- Description: ALU Control Decoder using ALUOp, funct3, and funct7
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_control is
    Port (
        alu_op   : in  std_logic_vector(1 downto 0);
        funct3   : in  std_logic_vector(2 downto 0);
        funct7   : in  std_logic_vector(6 downto 0);
        alu_ctrl : out std_logic_vector(2 downto 0)
    );
end alu_control;

architecture Behavioral of alu_control is
    constant ALU_ADD : std_logic_vector(2 downto 0) := "000";
    constant ALU_SUB : std_logic_vector(2 downto 0) := "001";
    constant ALU_AND : std_logic_vector(2 downto 0) := "010";
    constant ALU_OR  : std_logic_vector(2 downto 0) := "011";
    constant ALU_SLT : std_logic_vector(2 downto 0) := "100";
begin
    process(alu_op, funct3, funct7)
    begin
        case alu_op is
            when "00" =>
                -- lw, sw, addi
                alu_ctrl <= ALU_ADD;

            when "01" =>
                -- beq
                alu_ctrl <= ALU_SUB;

            when "10" =>
                -- R-type instructions
                case funct3 is
                    when "000" =>
                        if funct7(5) = '1' then
                            alu_ctrl <= ALU_SUB; -- sub
                        else
                            alu_ctrl <= ALU_ADD; -- add
                        end if;
                    when "111" =>
                        alu_ctrl <= ALU_AND;     -- and
                    when "110" =>
                        alu_ctrl <= ALU_OR;      -- or
                    when "010" =>
                        alu_ctrl <= ALU_SLT;     -- slt
                    when others =>
                        alu_ctrl <= ALU_ADD;
                end case;

            when others =>
                alu_ctrl <= ALU_ADD;
        end case;
    end process;
end Behavioral;
