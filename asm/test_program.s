# V-RISC (RV32I Subset) Verification Program
# Tests: all 9 instructions (add, sub, and, or, slt, addi, lw, sw, beq),
#        negative immediates, writing to x0, and a loop with beq.
#
# Addr   Machine Code   Assembly                 Effect / Verification
# -----------------------------------------------------------------------------
# 0x00   0x00500093     addi x1, x0, 5           # x1 = 5
# 0x04   0xFFD00113     addi x2, x0, -3          # x2 = -3 (negative immediate)
# 0x08   0x00A08013     addi x0, x1, 10          # write to x0 -> must remain 0
# 0x0C   0x002081B3     add  x3, x1, x2          # x3 = 5 + (-3) = 2
# 0x10   0x40208233     sub  x4, x1, x2          # x4 = 5 - (-3) = 8
# 0x14   0x0040F2B3     and  x5, x1, x4          # x5 = 5 & 8 = 0
# 0x18   0x0040E333     or   x6, x1, x4          # x6 = 5 | 8 = 13 (0xD)
# 0x1C   0x001123B3     slt  x7, x2, x1          # x7 = (-3 < 5) ? 1 : 0 => 1
# 0x20   0x00602223     sw   x6, 4(x0)           # DMEM[4] = 13 (also verifies x0 == 0)
# 0x24   0x00402403     lw   x8, 4(x0)           # x8 = DMEM[4] = 13
# 0x28   0x00300493     addi x9, x0, 3           # loop counter x9 = 3
# 0x2C   0x00000513     addi x10, x0, 0          # accumulator x10 = 0
# LOOP:
# 0x30   0x00048863     beq  x9, x0, DONE (+16)  # if x9 == 0 jump to 0x40
# 0x34   0x00950533     add  x10, x10, x9        # x10 += x9 (0+3+2+1 = 6)
# 0x38   0xFFF48493     addi x9, x9, -1          # x9 -= 1 (negative immediate)
# 0x3C   0xFE000AE3     beq  x0, x0, LOOP (-12)  # jump back to 0x30
# DONE:
# 0x40   0x00A02423     sw   x10, 8(x0)          # DMEM[8] = 6
# HALT:
# 0x44   0x00000063     beq  x0, x0, 0           # stay at 0x44
