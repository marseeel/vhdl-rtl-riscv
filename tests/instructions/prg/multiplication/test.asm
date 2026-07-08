#
# @author:Don Dennis
# multiplication_repeated_addition.rvi
#
# Multiplication using repeated addition
# a*b is returned in r5

# r1:a, r2:b, r3: is_neg
# r5: ans

addi $1, $1, 134
addi $2, $2, 49
# 134 * 49

_START_:
    addi $3, $0, 0
    addi $5, $0, 0
    blt  $0, $1, LOOP
    addi $3, $0, 1
    addi $4, $0, -1
    xor  $1, $1, $4
    addi $1, $1, 1
LOOP:
    beq $0, $1, DONE
    add $5, $5, $2
    addi $1, $1, -1
    jal $0, LOOP
DONE:
    beq $0, $3, RET
    addi $4, $0, -1
    xor  $5, $5, $4
    addi $5, $5, 1
RET:
    addi $0, $0, 0

# r5 = 0x19a6
# Memory observable outputs at 0x0600
addi $31, $0, 1536
sw $31, $5, 0
