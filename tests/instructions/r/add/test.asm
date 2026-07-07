# ADD test

# setup
addi $5, $5, 170
addi $7, $7, 70
addi $8, $8, 4095
addi $9, $9, 2
addi $10, $10, -70

# Add zero to itself
add $1, $1, $0
# r1 = 0

# add random immediate
add $4, $4, $5
# r4 = r5 (170)


# add register to another register
add $12, $4, $7
# r1 (325) = r4 (170) + r7 (70)

# add -1 to register (results in sign extend)
add $2, $2, $8
# r2 = 0xFFFFFFFF

# cause overflow
add $3, $2, $9
# r3 = 1

add $6, $10, $5
# r6 = 0x64

add $11, $10, $9
# r11 = 0xFFFFFFBC

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $4, 12
sw $31, $6, 16
sw $31, $11, 20
sw $31, $12, 24
