# JALR test

# Assembler does not support using labels as immediates

addi $1, $0, 15
addi $1, $0, 0
# A address is 20
addi $1, $1, 24


jalr $0, $1, 0

# not executed
addi $5, $0, 255
addi $9, $0, 255

A:
  addi $4, $0, 255
  # B address is 32
  addi $2, $0, 36
  jalr $3, $2, 4


B:
  addi $6, $6, 255
  # jump here
  addi $7, $7, 255
  addi $8, $8, 255

# outcome
# r4 = 255
# r5 = 0
# r6 = 0
# r7 = 255
# r8 = 255
# r9 = 0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $3, 0
sw $31, $4, 4
sw $31, $5, 8
sw $31, $6, 12
sw $31, $7, 16
sw $31, $8, 20
sw $31, $9, 24
