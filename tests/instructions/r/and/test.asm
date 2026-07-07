# AND test

# Prepare registers using ADDI

addi $1, $1, 188
addi $7, $7, 4095
addi $8, $8, 15
addi $9, $9, -16

# test with only 0s
and $3, $1, $0
# r3 = 0x0

# test with only 1s
and $4, $1, $7
# r4 = 0xBC

# different test
and $5, $1, $8
# r5 = 0x0C

# test using sign extended negative
and $6, $1, $9
# r6 = 0xB0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $3, 0
sw $31, $4, 4
sw $31, $5, 8
sw $31, $6, 12
