# SW test
# "Data segment" at 0x0400
addi $1, $0, 1024

# Prepare
addi $4, $0, 170
slli $5, $4, 8
or $4, $4, $5
slli $5, $4, 16
or $4, $4, $5
# $4 = 0xAAAAAAAA

addi $6, $0, 120
slli $6, $6, 8
addi $6, $6, 86
slli $6, $6, 8
addi $6, $6, 52
slli $6, $6, 8
addi $6, $6, 18
# $6 = 0x78563412

addi $7, $0, -1
# $7 = 0xFFFFFFFF

# Normal store

sw $1, $4, 0
# Mem(0x400) = 0xAAAAAAAA
lw $20, $1, 0
# r20 = 0xAAAAAAAA

# Misaligned store (offset 1)

addi $1, $1, 4

sw $1, $6, 1
# Address 0x405. Should be truncated to 0x404.
# Mem(0x404) = 0x78563412
lw $21, $1, 0
# r21 = 0x78563412

# Misaligned store (offset 2)

addi $1, $1, 4

sw $1, $7, 2
# Address 0x40A. Should be truncated to 0x408.
# Mem(0x408) = 0xFFFFFFFF
lw $22, $1, 0
# r22 = 0xFFFFFFFF

# Misaligned store (offset 3)
addi $8, $0, 0
sw $1, $8, 3
# Address 0x40B. Should be truncated to 0x408.
# Mem(0x408) = 0x00000000
lw $23, $1, 0
# r23 = 0x00000000

# Misaligned store (offset -1)

addi $1, $1, 8

sw $1, $7, -1
# Address 0x40F. Should be truncated to 0x40C.
# Mem(0x40C) = 0xFFFFFFFF
lw $24, $1, -4
# r24 = 0xFFFFFFFF
