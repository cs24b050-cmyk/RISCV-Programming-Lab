.section .data
side: .word 5
base: .word 4
height: .word 6
SVT: .space 16
TVT: .space 16
SO: .space 16
TO: .space 16

.section .text
.global main

TA:
    lw t0,8(a0)
    lw t1,12(a0)
    mul a0,t0,t1
    srli a0,a0,1
    ret
TP:
    lw a0,8(a0)
    slli t0,a0,1
    add a0,a0,t0
    ret
SP:
    lw a0,8(a0)
    slli a0,a0,2
    ret
SA:
    lw a0,8(a0)
    mul a0,a0,a0
    ret
dispatcher:
    lw t0,0(a0)
    slli a1,a1,3
    add t0,t0,a1
    lw t0,0(t0)
    sw ra, 0(sp)
    jalr t0
    lw ra, 0(sp)
    ret

main:
    la t0, SVT
    la t1, SA
    sw t1,0(t0)
    la t1, SP
    sw t1,8(t0)
    la t1,SO
    sw t0,0(t1)
    li t0,5
    sw t0,8(t1)
    la t0, TVT
    la t1, TA
    sw t1,0(t0)
    la t1,TP
    sw t1,8(t0)
    la t1,TO
    sw t0,0(t1)
    li t0,4
    sw t0,8(t1)
    li t0,6
    sw t0,12(t1)
    la a0,SO
    li a1,0
    jal dispatcher
    mv a3, a0
    la a0,SO
    li a1,1
    jal dispatcher
    mv a4, a0
    la a0,TO
    li a1,0
    jal dispatcher
    mv a5, a0
    la a0,TO
    li a1,1
    jal dispatcher
    mv a6, a0

    #results are in a3,a4,a5,a6
    j exit
exit:
    li a7, 91
    ecall

