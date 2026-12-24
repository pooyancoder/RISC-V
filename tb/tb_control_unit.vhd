----------------------------------------------------------------------------------
-- Testbench: tb_control_unit
-- Description: Unit testbench for Main Control Unit
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_control_unit is
end tb_control_unit;

architecture Behavioral of tb_control_unit is
    signal opcode : std_logic_vector(6 downto 0);
    signal reg_write, alu_src, mem_read, mem_write, mem_to_reg, branch : std_logic;
    signal imm_src, alu_op : std_logic_vector(1 downto 0);
begin
    UUT: entity work.control_unit
        port map (
            opcode     => opcode,
            reg_write  => reg_write,
            alu_src    => alu_src,
            mem_read   => mem_read,
            mem_write  => mem_write,
            mem_to_reg => mem_to_reg,
            branch     => branch,
            imm_src    => imm_src,
            alu_op     => alu_op
        );

    process
    begin
        -- R-type
        opcode <= "0110011";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '0' and mem_read = '0' and mem_write = '0' and
               mem_to_reg = '0' and branch = '0' and alu_op = "10"
            report "Control Unit R-type failed" severity error;

        -- ADDI
        opcode <= "0010011";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and mem_to_reg = '0' and imm_src = "00" and alu_op = "00"
            report "Control Unit ADDI failed" severity error;

        -- LW
        opcode <= "0000011";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and mem_read = '1' and mem_to_reg = '1' and imm_src = "00" and alu_op = "00"
            report "Control Unit LW failed" severity error;

        -- SW
        opcode <= "0100011";
        wait for 10 ns;
        assert reg_write = '0' and alu_src = '1' and mem_write = '1' and imm_src = "01" and alu_op = "00"
            report "Control Unit SW failed" severity error;

        -- BEQ
        opcode <= "1100011";
        wait for 10 ns;
        assert reg_write = '0' and alu_src = '0' and branch = '1' and imm_src = "10" and alu_op = "01"
            report "Control Unit BEQ failed" severity error;

        report "tb_control_unit PASSED!" severity note;
        wait;
    end process;
end Behavioral;
