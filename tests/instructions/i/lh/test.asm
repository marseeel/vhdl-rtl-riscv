#LH test

addi $10, $0, 1024

addi $5, $0, 1023
sw $10, $5, 0          

addi $6, $0, -2048
sw $10, $6, 4           

lh $4, $10, 0
# r4 = 0x000003FF

lh $5, $10, 6
# r5 = 0xFFFFFFFF

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
