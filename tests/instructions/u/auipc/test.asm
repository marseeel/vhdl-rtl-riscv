# AUIPC test

addi $0, $0, 0

auipc $1, 0
# r1 = 4

auipc $2, 0
# r2 = 0x8

auipc $3, 255
# r3 = 0x000FF00C

auipc $4, -1
# r4 = FFFFF010

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $4, 12
