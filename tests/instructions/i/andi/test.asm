# ANDI test

# Prepare registers using ADDI

addi $1, $1, 188


# test with only 0s
andi $3, $1, 0
# r3 = 0x0

# test with only 1s
andi $4, $1, 4095
# r4 = 0xBC

# different test
andi $5, $1, 15
# r5 = 0x0C

# test using sign extended negative
andi $6, $1, -16
# r6 = 0xB0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $3, 0
sw $31, $4, 4
sw $31, $5, 8
sw $31, $6, 12
