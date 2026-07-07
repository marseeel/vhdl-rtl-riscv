# SLLI test

# Prepare registers using ADDI

addi $1, $1, 1
addi $2, $2, 188
addi $3, $3, -1
addi $4, $4, -2048


slli $5, $1, 8
# r5 = 0x100

slli $6, $2, 3
# r6 = 0x5E0

slli $7, $1, 31
slti $8, $7, 0
# r7 = 0x80000000
# r8 = 1 max neg < 0

slli $9, $3, 3
# r9 = 0xfffffff8

slli $10, $4, 1
# r10 = 0xfffff000

slli $11, $1, -16
# r11 = 0x10000

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $5, 0
sw $31, $6, 4
sw $31, $7, 8
sw $31, $8, 12
sw $31, $9, 16
sw $31, $10, 20
sw $31, $11, 24
