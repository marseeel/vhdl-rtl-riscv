# SUB test

# setup
addi $1, $1, 1
addi $2, $2, 70
addi $3, $3, 2047
addi $4, $4, 2
addi $5, $5, -70

# sub 1 from 0
sub $10, $0, $1
# r10 = 0xffffffff

# sub two positive numbers
sub $11, $3, $2
# r11 = 0x7B9


# sub negative from positive
sub $12, $2, $5
# r12 = 0x8c

# sub positive from negative
sub $13, $5, $2
# r2 = 0xffffff74

# sub negative from negative
sub $14, $2, $2
# r14 = 0

# sub bigger positive from smaller
sub $15, $4, $2
# r15 = 0xffffffbc

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $10, 0
sw $31, $11, 4
sw $31, $12, 8
sw $31, $13, 12
sw $31, $14, 16
sw $31, $15, 20
