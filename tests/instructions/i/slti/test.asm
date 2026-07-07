# SLTI test

# Prepare registers using ADDI

addi $1, $1, 188
addi $2, $2, 1
addi $3, $3, -1
addi $4, $4, -15


slti $5, $1, 190
# r5 = 1 188 < 190

slti $6, $1, 170
# r6 = 0 188 > 170

slti $7, $2, 0
# r7 = 0 1 > 0

slti $8, $3, 0
# r8 = 1 -1 < 0

slti $9, $4, -1
# r9 = 1 -15 < -1

slti $10, $4, -174
# r10 = 0 -15 > -174

slti $11, $4, 50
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
