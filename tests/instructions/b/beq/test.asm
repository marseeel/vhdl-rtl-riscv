# BEQ test

addi $1, $1, 10
addi $2, $2, 25
addi $3, $3, 25

beq $0, $0, A

# not executed
addi $6, $0, 255

A:
  beq $1, $2, END
  # executed
  addi $4, $4, 255
  beq $2, $3, END
  # not executed
  addi $7, $0, 255

END:
  addi $5, $5, 255

# outcome
# r4 = 255
# r5 = 255
# r6 = 0
# r7 = 0

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
sw $31, $6, 8
sw $31, $7, 12
