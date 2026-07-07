# SH test
# "Data segment" at 0x0400
addi $1, $0, 1024

# Prepare
addi $4, $0, 187
slli $5, $4, 8
or $4, $4, $5
# $4 = 0x0000BBBB

addi $6, $0, 120
slli $6, $6, 8
addi $6, $6, 86
# $6 = 0x00007856

addi $7, $0, 255
slli $7, $7, 8
addi $7, $7, 255
# $7 = 0x0000FFFF

# Normal store

sh $1, $4, 0
# Mem(0x400) = 0x0000BBBB
lw $20, $1, 0
# r20 = 0x0000BBBB

# Misaligned store (offset 1)

addi $1, $1, 4

sh $1, $6, 1
# Address 0x405. Should be truncated to 0x404.
# Mem(0x404) = 0x00007856
lw $21, $1, 0
# r21 = 0x00007856

# Offset store (offset 2)

addi $1, $1, 4

sh $1, $7, 2
# Mem(0x408) = 0xFFFF0000
lw $22, $1, 0
# r22 = 0xFFFF0000

# Misaligned store (offset 3)
addi $8, $0, 0
sh $1, $8, 3
# Address 0x40B. Should be truncated to 0x408.
# Mem(0x408) = 0x00000000
lw $23, $1, 0
# r23 = 0x00000000

# Misaligned store (offset -1)

addi $1, $1, 8

sh $1, $7, -1
# Address 0x40F. Should be truncated to 0x40E.
# Mem(0x40C) = 0xFFFF0000
lw $24, $1, -4
# r24 = 0xFFFF0000
