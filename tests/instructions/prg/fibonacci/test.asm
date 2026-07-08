#
# @author:Don Dennis
# nth_fibonacci_number.rvi
#
# Find the Nth fibonacci number.
# $5 holds N and ans returned in #3

# calculate 45th fibonacci number
# r3 = 0x43A53F82

# god this assembler is so buggy

addi $5, $0, 45
addi $1, $0, 1
addi $2, $0, 0
addi $3, $0, 0
addi $4, $0, 1
FOR:
    add $3, $1, $2
    add $2, $0, $1
    add $1, $0, $3
    addi $4, $4, 1
    blt $4, $5, FOR
HALT:
    addi $0, $0, 0

# Memory-observable outputs at 0x0600
addi $31, $0, 1536
sw $31,$3, 0
