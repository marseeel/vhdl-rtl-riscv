# SLL test

# Prepare registers using ADDI

addi $1, $1, 1
addi $2, $2, 188
addi $3, $3, -1
addi $4, $4, -2048
addi $20, $20, 8
addi $21, $21, 3
addi $22, $22, 31
addi $23, $23, -16


sll $5, $1, $20
# r5 = 0x100

sll $6, $2, $21
# r6 = 0x5E0

sll $7, $1, $22
slti $8, $7, 0
# r7 = 0x80000000
# r8 = 1 max neg < 0

sll $9, $3, $21
# r9 = 0xfffffff8

sll $10, $4, $1
# r10 = 0xfffff000

sll $11, $1, $23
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
