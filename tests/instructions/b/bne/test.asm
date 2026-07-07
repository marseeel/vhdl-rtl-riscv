# BNE test

addi $1, $1, 10
addi $2, $2, 25
addi $3, $3, 25

bne $0, $0, A

# executed
addi $6, $0, 255

A:
  bne $1, $2, END
  #  not executed
  addi $4, $4, 255
B:
  bne $2, $3, END
  # executed
  addi $7, $0, 255
  jal $0, HALT

END:
  addi $5, $5, 255
  jal $0, B

HALT:
  addi $0, $0, 0

# outcome
# r4 = 0
# r5 = 255
# r6 = 255
# r7 = 255

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $4, 0
sw $31, $5, 4
sw $31, $6, 8
sw $31, $7, 12
