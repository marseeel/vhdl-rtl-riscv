# SLT test

# Prepare registers using ADDI

addi $1, $1, 188
addi $2, $2, 1
addi $3, $3, -1
addi $4, $4, -15

addi $20, $20, 190
addi $21, $21, 170
addi $22, $22, -1
addi $23, $23, -174
addi $24, $24, 50

slt $5, $1, $20
# r5 = 1 188 < 190

slt $6, $1, $21
# r6 = 0 188 > 170

slt $7, $2, $0
# r7 = 0 1 > 0

slt $8, $3, $0
# r8 = 1 -1 < 0

slt $9, $4, $22
# r9 = 1 -15 < -1

slt $10, $4, $23
# r10 = 0 -15 > -174

slt $11, $4, $24
# r11 = 1 -15 < 50

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $5, 0
sw $31, $6, 4
sw $31, $7, 8
sw $31, $8, 12
sw $31, $9, 16
sw $31, $10, 20
sw $31, $11, 24
