# LUI test

lui $1, 1
# r1 = 0x1000

lui $2, 255
# r2 = 0xff000

lui $3, -1
# r3 = 0xfffff000

lui $4, 1048575
# r4 = 0xfffff000

lui $5, 524287
# r5 = 0x7ffff000

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $4, 12
sw $31, $5, 16
