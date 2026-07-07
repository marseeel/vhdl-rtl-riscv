# JAL test

jal $6, START
# these instructions are not executed
addi $1, $1, -1
addi $2, $2, -1
addi $3, $3, -1
addi $4, $4, -1
addi $5, $5, -1

A:
  addi $3, $3, 255
  jal $4, END

@0x1000
START:
  addi $1, $1, 255
  addi $1, $1, 255
  jal $2, A

END:
  addi $5, $5, 255

# outcome
# r1 = 1fe
# r2 = PC+4
# r3 = ff
# r4 = PC+4
# r5 = ff

# Memory-observable outputs at 0x0600.
addi $31, $0, 1536
sw $31, $1, 0
sw $31, $2, 4
sw $31, $3, 8
sw $31, $4, 12
sw $31, $5, 16
sw $31, $6, 20
