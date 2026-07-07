# OR test

# Prepare registers using ADDI

addi $1, $1, 188
addi $7, $7, 4095
addi $8, $8, 15
addi $9, $9, -16

# test with only 1s
or $4, $1, $7
# r4 = 0xffffffff

# different test
or $5, $1, $8
# r5 = 0xBF

# test using sign extended negative
or $6, $1, $9
# r6 = 0xfffffffc

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
sw $31, $6, 8
