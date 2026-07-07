# XORI test

# Prepare registers using ADDI

addi $1, $1, 188


# test with only 0s
xori $3, $1, 0
# r3 = 0xBC

# test with only 1s
xori $4, $1, 4095
# r4 = 0xffffff43

# different test
xori $5, $1, 15
# r5 = 0xB3

# test using sign extended negative
xori $6, $1, -16
# r6 = 0xffffff4c

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $3, 0
sw $31, $4, 4
sw $31, $5, 8
sw $31, $6, 12
