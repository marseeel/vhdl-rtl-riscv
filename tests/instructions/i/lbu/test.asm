#LBU test

addi $10, $0, 1024

addi $5, $0, 1023
sw $10, $5, 0

addi $6, $0, -2048
sw $10, $6, 4

lbu $1, $10, 0
# r1 = 0x000000FF

lbu $2, $10, 1
# r2 = 0x00000003

lbu $3, $10, 5
# r3 = 0x000000F8

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
