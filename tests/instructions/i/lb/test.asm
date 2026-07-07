#LB test

addi $10, $0, 1024


addi $5, $0, 1023
sw $10, $5, 0           

addi $6, $0, -2048
sw $10 ,$6, 4            

lb $1,$10,0
# r1 = 0xFFFFFFFF


lb $2, $10, 1
# r2 = 0x00000003


lb $3, $10, 5
# r3 = 0xFFFFFFF8

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
