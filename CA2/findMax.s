add ×8, x0, x0
add x9, x0, x0
add ×18, x0, x0
loop:
siti ×5, ×18, 80 beq ×5, x0, ENDLOOP
add ×20, ×8, ×18 1w x6, 0(×20)
slt ×7, X9, ×6
beq ×7, x0, ENDIF
add x9, x0, x6
WENDIF:
addi x18, ×18, 4
jal x19, 100p
ENDLOOP: