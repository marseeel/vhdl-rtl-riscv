# SRA test

# Prepare registers using ADDI

addi $1, $1, 1
addi $2, $2, 188
addi $3, $3, -60
addi $4, $4, -2048

addi $12, $12, 2047
slli $12, $12, 6
# r12 = 0x1FFC0

addi $20, $20, 1032
addi $21, $21, 1027
addi $22, $22, 1055
addi $23, $23, 1025
addi $24, $24, 1024

# due to pretty crappy way this assembler is written
# all immediates here need to be ored against func7 of srai
# otherwise instruction will be encoded as srli (despite different mnemonic
# assembler will just print warning about invalid func7)
# same bug happens when using negative immediate
# for some reason it works with slli though

# 1032 = 8 | 0b0100000 00000
sra $5, $1, $20
# r5 = 0x0

# 1027 = 3 | 0b0100000 00000
sra $6, $2, $21
# r6 = 0x17

# 1055 = 31 | 0b0100000 00000
sra $7, $3, $22
slti $8, $7, 0
# r7 = 0xffffffff
# r8 = 1 -1 < 0

# 1027 = 3 | 0b0100000 00000
sra $9, $3, $21
# r9 = 0xfffffff8

# 1025 = 1 | 0b0100000 00000
sra $10, $4, $23
# r10 = 0xfffffc00

# bug in assembler prevents using negative numbers are immediates here
# 1024 = 0 | 0b0100000 00000
sra $11, $12, $24
# r11 = 0x1FFC0

addi $0,$0,0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $5, 0
sw $31, $6, 4
sw $31, $7, 8
sw $31, $8, 12
sw $31, $9, 16
sw $31, $10, 20
sw $31, $11, 24

