----------------------------------------------------------------------------------
-- Testbench: tb_alu_control
-- Description: Unit testbench for ALU Control Decoder
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_alu_control is
end tb_alu_control;

architecture Behavioral of tb_alu_control is
    signal alu_op   : std_logic_vector(1 downto 0);
    signal funct3   : std_logic_vector(2 downto 0);
    signal funct7   : std_logic_vector(6 downto 0);
    signal alu_ctrl : std_logic_vector(2 downto 0);
begin
    UUT: entity work.alu_control
        port map (
            alu_op   => alu_op,
            funct3   => funct3,
            funct7   => funct7,
            alu_ctrl => alu_ctrl
        );

    process
    begin
        -- lw / sw / addi -> ADD ("000")
        alu_op <= "00"; funct3 <= "000"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "000" report "ALUControl alu_op=00 failed" severity error;

        -- beq -> SUB ("001")
        alu_op <= "01"; funct3 <= "000"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "001" report "ALUControl alu_op=01 failed" severity error;

        -- R-type ADD
        alu_op <= "10"; funct3 <= "000"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "000" report "ALUControl R-ADD failed" severity error;

        -- R-type SUB
        alu_op <= "10"; funct3 <= "000"; funct7 <= "0100000";
        wait for 10 ns;
        assert alu_ctrl = "001" report "ALUControl R-SUB failed" severity error;

        -- R-type AND
        alu_op <= "10"; funct3 <= "111"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "010" report "ALUControl R-AND failed" severity error;

        -- R-type OR
        alu_op <= "10"; funct3 <= "110"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "011" report "ALUControl R-OR failed" severity error;

        -- R-type SLT
        alu_op <= "10"; funct3 <= "010"; funct7 <= "0000000";
        wait for 10 ns;
        assert alu_ctrl = "100" report "ALUControl R-SLT failed" severity error;

        report "tb_alu_control PASSED!" severity note;
        wait;
    end process;
end Behavioral;
