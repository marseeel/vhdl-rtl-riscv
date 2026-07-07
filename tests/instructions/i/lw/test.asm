#LW test
# store value in the memory that can be used to test lw instructions 
addi $10, $0, 1024
addi $11, $0, 1028

addi $5, $0, 170  
addi $6, $0, 255 

sw $10, $5, 0            
sw $10, $6, 4          

# No Offset
# load word of addr stored in register 10 (1024) into r1 
lw $1, $10, 0         
# r1 = 0x0000000A

# Positive Offset
# load word of addr stored in register 10 with offset 4 (1028) into r2
lw $2, $10, 4
# r2 = 0x000000FF         

# Negative Offset
lw $3, $11, -4
# r3 = 0x0000000A

# Protection of register zero
lw $0, $10, 0
# r0 = 0x00000000

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $0, 12
