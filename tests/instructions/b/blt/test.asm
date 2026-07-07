# BLT test

addi $1, $1, 10
addi $2, $2, 25
addi $3, $3, 25
addi $20, $20, -59
addi $21, $21, -15

blt $0, $0, A

# executed
addi $4, $0, 255
addi $4, $0, 255

blt $1, $2, A

# not executed
addi $6, $0, 255

A:
  blt $1, $20, END
  # executed
  addi $5, $0, 255
  blt $20, $21, END
  # not executed
  addi $7, $0, 255
  addi $8, $0, -255

END:
  addi $8, $8, 255

# outcome
# r4 = 255
# r5 = 255
# r6 = 0
# r7 = 0
# r8 = 255

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
sw $31, $6, 8
sw $31, $7, 12
sw $31, $8, 16
