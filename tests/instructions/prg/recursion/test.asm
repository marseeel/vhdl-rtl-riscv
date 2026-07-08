#
# @author:Don Dennis
# recursive_sum_of_n.rvi
#
# Finds sum of the first N
# numbers recursively. Demonstrates
# how recursive functions can be added.
#
# $31: Return Address
# $30: Stack Pointer
# $29: Return Value
# $1 : N

# sum of first 512 numbers
# r29 = 0x20100

_START:
  addi $30, $0, 2047
  addi $30, $30, 2047
  addi $30, $30, 2
	addi $1, $0, 512
	jal $31, FAB
HALT:
	jal $31, END

FAB:
	addi $3, $31, 0
	jal $31, PUSH
	addi $4, $0, 2
	blt $1, $4, RET_ONE
	add $3, $0, $1
	jal $31, PUSH
	addi $1, $1, -1
	jal $31, FAB
	jal $31, POP
	add $29, $29, $3
	addi $3, $0, 0
	beq $3, $0, RET
RET_ONE:
	addi $29, $0, 1
RET:
	jal $31, POP
	add $31, $0, $3
	jalr $0, $31, 0

PUSH:
	addi $30, $30, 4
	sw   $30, $3, 0
	jalr $0, $31, 0
POP:
	lw $3, $30, 0
	addi $30, $30, -4
	jalr $0, $31, 0

SWAP:
	add $3, $0, $1
	add $1, $0, $2
	add $2, $0, $3
	jalr $0, $31, 0

END:
  addi $0, $0, 0
# Memory-observable outputs at 0x0600
addi $31, $0, 1536
sw $31, $29, 0
