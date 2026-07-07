# ORI test

# Prepare registers using ADDI

addi $1, $1, 188

# test with only 1s
ori $4, $1, 4095
# r4 = 0xffffffff

# different test
ori $5, $1, 15
# r5 = 0xBF

# test using sign extended negative
ori $6, $1, -16
# r6 = 0xfffffffc

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
sw $31, $6, 8
