# SRLI test

# Prepare registers using ADDI

addi $1, $1, 1
addi $2, $2, 188
addi $3, $3, -60
addi $4, $4, -2048

addi $12, $12, 2047
slli $12, $12, 6
# r12 = 0x1FFC0

srli $5, $1, 8
# r5 = 0x0

srli $6, $2, 3
# r6 = 0x17

srli $7, $3, 31
slti $8, $7, 0
# r7 = 0x00000001
# r8 = 0 1 > 0

srli $9, $3, 3
# r9 = 0x1FFFFFF8

srli $10, $4, 1
# r10 = 0x7FFFFC00

# bug in assembler prevents using negative numbers are immediates here
srli $11, $12, 0
# r11 = 0x1FFC0

addi $0,$0,0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $5, 0
sw $31, $6, 4
sw $31, $7, 8
sw $31, $8, 12
sw $31, $9, 16
sw $31, $10, 20
sw $31, $11, 24
