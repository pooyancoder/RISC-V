----------------------------------------------------------------------------------
-- Module Name: control_unit - Behavioral
-- Description: Main Decoder for RV32I Subset (R, I, S, B formats)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        opcode     : in  std_logic_vector(6 downto 0);
        reg_write  : out std_logic;
        alu_src    : out std_logic;
        mem_read   : out std_logic;
        mem_write  : out std_logic;
        mem_to_reg : out std_logic;
        branch     : out std_logic;
        imm_src    : out std_logic_vector(1 downto 0);
        alu_op     : out std_logic_vector(1 downto 0)
    );
end control_unit;

architecture Behavioral of control_unit is
    -- Supported RV32I Opcodes
    constant OP_R_TYPE : std_logic_vector(6 downto 0) := "0110011"; -- add, sub, and, or, slt
    constant OP_ADDI   : std_logic_vector(6 downto 0) := "0010011"; -- addi
    constant OP_LW     : std_logic_vector(6 downto 0) := "0000011"; -- lw
    constant OP_SW     : std_logic_vector(6 downto 0) := "0100011"; -- sw
    constant OP_BEQ    : std_logic_vector(6 downto 0) := "1100011"; -- beq
begin
    process(opcode)
    begin
        -- Safe defaults
        reg_write  <= '0';
        alu_src    <= '0';
        mem_read   <= '0';
        mem_write  <= '0';
        mem_to_reg <= '0';
        branch     <= '0';
        imm_src    <= "00";
        alu_op     <= "00";

        case opcode is
            when OP_R_TYPE =>
                reg_write  <= '1';
                alu_src    <= '0';
                mem_to_reg <= '0';
                alu_op     <= "10";

            when OP_ADDI =>
                reg_write  <= '1';
                alu_src    <= '1';
                mem_to_reg <= '0';
                imm_src    <= "00";
                alu_op     <= "00";

            when OP_LW =>
                reg_write  <= '1';
                alu_src    <= '1';
                mem_read   <= '1';
                mem_to_reg <= '1';
                imm_src    <= "00";
                alu_op     <= "00";

            when OP_SW =>
                alu_src    <= '1';
                mem_write  <= '1';
                imm_src    <= "01";
                alu_op     <= "00";

            when OP_BEQ =>
                alu_src    <= '0';
                branch     <= '1';
                imm_src    <= "10";
                alu_op     <= "01";

            when others =>
                -- Unknown opcode: keep all write/branch signals disabled
                null;
        end case;
    end process;
end Behavioral;
