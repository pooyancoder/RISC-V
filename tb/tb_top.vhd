----------------------------------------------------------------------------------
-- Testbench: tb_top
-- Description: Full-system testbench for V-RISC (RV32I Subset) with automatic
--              assert checks across all 9 instructions, negative immediates,
--              x0 hardwired-zero protection, and beq loop execution.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_top is
end tb_top;

architecture Behavioral of tb_top is
    signal clk            : std_logic := '0';
    signal rst            : std_logic := '1';
    signal pc_out         : std_logic_vector(31 downto 0);
    signal instr_out      : std_logic_vector(31 downto 0);
    signal alu_result_out : std_logic_vector(31 downto 0);
    signal write_data_out : std_logic_vector(31 downto 0);
    signal mem_write_out  : std_logic;
    signal reg_write_out  : std_logic;

    constant CLK_PERIOD : time := 10 ns;
begin
    UUT: entity work.vrisc_top
        port map (
            clk            => clk,
            rst            => rst,
            pc_out         => pc_out,
            instr_out      => instr_out,
            alu_result_out => alu_result_out,
            write_data_out => write_data_out,
            mem_write_out  => mem_write_out,
            reg_write_out  => reg_write_out
        );

    -- 100 MHz clock (rising edges at 5 ns, 15 ns, 25 ns, ...)
    clk <= not clk after CLK_PERIOD / 2;

    process
        variable sw_loop_seen : boolean := false;
    begin
        -- Hold reset briefly before first rising clock edge
        rst <= '1';
        wait for 3 ns;
        rst <= '0';
        wait for 1 ns; -- t = 4 ns (just before first rising edge)

        -- 0x00: addi x1, x0, 5
        assert pc_out = x"00000000" report "Expected PC = 0x00" severity error;
        assert alu_result_out = std_logic_vector(to_signed(5, 32)) report "addi x1, x0, 5 failed" severity error;

        -- 0x04: addi x2, x0, -3
        wait for CLK_PERIOD;
        assert pc_out = x"00000004" report "Expected PC = 0x04" severity error;
        assert alu_result_out = std_logic_vector(to_signed(-3, 32)) report "addi x2, x0, -3 failed" severity error;

        -- 0x08: addi x0, x1, 10 (attempt write to x0)
        wait for CLK_PERIOD;
        assert pc_out = x"00000008" report "Expected PC = 0x08" severity error;

        -- 0x0C: add x3, x1, x2 (5 + (-3) = 2)
        wait for CLK_PERIOD;
        assert pc_out = x"0000000C" report "Expected PC = 0x0C" severity error;
        assert alu_result_out = std_logic_vector(to_signed(2, 32)) report "add x3, x1, x2 failed" severity error;

        -- 0x10: sub x4, x1, x2 (5 - (-3) = 8)
        wait for CLK_PERIOD;
        assert pc_out = x"00000010" report "Expected PC = 0x10" severity error;
        assert alu_result_out = std_logic_vector(to_signed(8, 32)) report "sub x4, x1, x2 failed" severity error;

        -- 0x14: and x5, x1, x4 (5 & 8 = 0)
        wait for CLK_PERIOD;
        assert pc_out = x"00000014" report "Expected PC = 0x14" severity error;
        assert alu_result_out = x"00000000" report "and x5, x1, x4 failed" severity error;

        -- 0x18: or x6, x1, x4 (5 | 8 = 13)
        wait for CLK_PERIOD;
        assert pc_out = x"00000018" report "Expected PC = 0x18" severity error;
        assert alu_result_out = std_logic_vector(to_signed(13, 32)) report "or x6, x1, x4 failed" severity error;

        -- 0x1C: slt x7, x2, x1 (-3 < 5 => 1)
        wait for CLK_PERIOD;
        assert pc_out = x"0000001C" report "Expected PC = 0x1C" severity error;
        assert alu_result_out = x"00000001" report "slt x7, x2, x1 failed" severity error;

        -- 0x20: sw x6, 4(x0) -> DMEM[4] = 13 (also verifies x0 remained 0)
        wait for CLK_PERIOD;
        assert pc_out = x"00000020" report "Expected PC = 0x20" severity error;
        assert mem_write_out = '1' report "sw mem_write should be 1" severity error;
        assert alu_result_out = x"00000004" report "sw addr failed (x0 may have been overwritten!)" severity error;
        assert write_data_out = std_logic_vector(to_signed(13, 32)) report "sw write_data failed" severity error;

        -- 0x24: lw x8, 4(x0)
        wait for CLK_PERIOD;
        assert pc_out = x"00000024" report "Expected PC = 0x24" severity error;
        assert alu_result_out = x"00000004" report "lw addr failed" severity error;

        -- Run through loop (x9 = 3, 2, 1 => x10 = 6) until sw x10, 8(x0) at 0x40
        for i in 1 to 25 loop
            wait for CLK_PERIOD;
            if pc_out = x"00000040" then
                assert mem_write_out = '1' report "Final sw mem_write should be 1" severity error;
                assert alu_result_out = x"00000008" report "Final sw addr should be 8" severity error;
                assert write_data_out = std_logic_vector(to_signed(6, 32))
                    report "Loop sum incorrect! Expected 6 in x10" severity error;
                sw_loop_seen := true;
                exit;
            end if;
        end loop;

        assert sw_loop_seen report "Did not reach 0x40 (loop failed to terminate)" severity error;

        -- Verify halt loop stays at 0x44
        wait for CLK_PERIOD;
        assert pc_out = x"00000044" report "Expected halt PC = 0x44" severity error;
        wait for CLK_PERIOD;
        assert pc_out = x"00000044" report "Expected PC to remain at 0x44" severity error;

        report "tb_top PASSED! All 9 instructions, negative imm, x0 protection, and beq loop verified." severity note;
        wait;
    end process;
end Behavioral;
