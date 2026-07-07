# BGE test

addi $1, $0, 10
addi $2, $0, 25
addi $3, $0, 25
addi $4, $0, -59
addi $5, $0, -10
addi $6, $0, -1

# first of all we can use BEQ test which should behave
# exactly the same
bge $0, $0, A

# not executed
addi $12, $0, 255

A:
  bge $1, $2, END_BEQ
  # executed 10 >= 25
  addi $10, $0, 255
  bge $2, $3, END_BEQ
  # not executed
  addi $13, $0, 255

END_BEQ:
  addi $11, $0, 255

# now we can do bge specific tests
bge $2, $4, B

# not executed 25 >= -59
addi $14, $0, 255

B:
  bge $6, $0, END
  # executed -1 >= 0
  addi $15, $0, 255
  bge $5, $4, END
  # not executed -10 >= -59
  addi $16, $0, 255

END:
  addi $17, $0, 255

# outcome
# r10 = 255
# r11 = 255
# r12 = 0
# r13 = 0
# r14 = 0
# r15 = 255
# r16 = 0
# r17 = 255

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $10, 0
sw $31, $11, 4
sw $31, $12, 8
sw $31, $13, 12
sw $31, $14, 16
sw $31, $15, 20
sw $31, $16, 24
sw $31, $17, 28
