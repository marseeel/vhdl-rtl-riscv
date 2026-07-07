# SB test

# Prepare registers using ADDI
# "Data segment" at 0x0400
addi $1, $1, 1024

addi $2, $2, 255


# Store at first byte
sb $1, $2, 0
# Mem(0x400) = 0x000000FF

addi $1, $1, 4

# Store at second byte
sb $1, $2, 1
# Mem(0x404) = 0x0000FF00

addi $1, $1, 4

# Store at third byte
sb $1, $2, 2
# Mem(0x408) = 0x00FF0000

addi $1, $1, 4
# Store at fourth byte
sb $1, $2, 3
# Mem(0x40C) = 0xFF000000

lw $10, $1, 0
# r10 = 0xFF000000

# Overwrite previous store
andi $3, $2, 0
addi $3, $0, 18
sb $1, $3, 3
# Mem(0x40C) = 0x12000000

addi $1, $1, 4
sb $1, $2, 0
sb $1, $2, 1
sb $1, $2, 2
sb $1, $2, 3
# Mem(0x410) = 0xFFFFFFFF
sb $1, $3, 2
# Mem(0x410) = 0xFF12FFFF
