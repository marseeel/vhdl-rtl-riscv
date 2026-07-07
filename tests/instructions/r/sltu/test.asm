# SLTU test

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

# same as SLTI but unsigned so all negatives are now larger than positives

sltu $5, $1, $20
# r5 = 1 188 < 190

sltu $6, $1, $21
# r6 = 0 188 > 170

sltu $7, $2, $0
# r7 = 0 1 > 0

sltu $8, $3, $0
# r8 = 0  un(-1) > 0

sltu $9, $4, $22
# r9 = 1 un(-15) < un(-1)

sltu $10, $4, $23
# r10 = 0 un(-15) > un(-174)

sltu $11, $4, $24
# r11 = 0 un(-15) > 50

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $5, 0
sw $31, $6, 4
sw $31, $7, 8
sw $31, $8, 12
sw $31, $9, 16
sw $31, $10, 20
sw $31, $11, 24
