----------------------------------------------------------------------------------
-- Testbench: tb_decoder
-- Description: Unit testbench for Instruction Field Decoder
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_decoder is
end tb_decoder;

architecture Behavioral of tb_decoder is
    signal instr          : std_logic_vector(31 downto 0);
    signal opcode, funct7 : std_logic_vector(6 downto 0);
    signal rd, rs1, rs2   : std_logic_vector(4 downto 0);
    signal funct3         : std_logic_vector(2 downto 0);
begin
    UUT: entity work.decoder
        port map (
            instr  => instr,
            opcode => opcode,
            rd     => rd,
            funct3 => funct3,
            rs1    => rs1,
            rs2    => rs2,
            funct7 => funct7
        );

    process
    begin
        -- sub x4, x1, x2 -> 0x40208233
        instr <= x"40208233";
        wait for 10 ns;
        assert opcode = "0110011" report "Decoder opcode failed" severity error;
        assert rd     = "00100"   report "Decoder rd failed"     severity error;
        assert funct3 = "000"     report "Decoder funct3 failed" severity error;
        assert rs1    = "00001"   report "Decoder rs1 failed"    severity error;
        assert rs2    = "00010"   report "Decoder rs2 failed"    severity error;
        assert funct7 = "0100000" report "Decoder funct7 failed" severity error;

        report "tb_decoder PASSED!" severity note;
        wait;
    end process;
end Behavioral;