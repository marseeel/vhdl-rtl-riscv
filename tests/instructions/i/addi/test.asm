# ADDI test

# Add zero to itself
addi $1, $1, 0
# r1 = 0

# add random immediate
addi $4, $4, 170
# r4 = 170


# add register to another register
addi $1, $4, 70
# r1 (325) = r4 (170) + 70

# add -1 to register (results in sign extend)
addi $2, $2, 4095
# r2 = 0xFFFFFFFF

# cause overflow
addi $3, $2, 2
# r3 = 1


# add maximum possible immediate to register
addi $6, $6, 2047
# r2 = 0x7FF

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $4, 12
sw $31, $6, 16
