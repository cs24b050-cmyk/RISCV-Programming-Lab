.data
n: .word 4
buffer: .space 21
newline: .asciz "\n"
oc: .byte '('
cc: .byte ')'

.text
.global main

main:
    lw a0, n # a0 is open
    lw a1, n # a1 is close
    li a2, 0 # a2 is idx and is intilized to 0
    jal ra, print
    li a7, 93
    ecall

    print:
        li t1, 0
        beq a0,t1,cond2
        cond2:
            beq a1,t1,base
        bgt a0,t1,if2
        bgt a1,a0,if3
        if3:
            la t0, buffer
            add t0,t0,a2
            lb t1, cc
            sb t1, 0(t0)
            addi sp,sp,-16
            sw ra, 12(sp)
            sw a0,8(sp)
            sw a1,4(sp)
            sw a2,0(sp)
            addi a1,a1,-1
            addi a2,a2,1
            jal ra, print
            lw ra, 12(sp)
            lw a0, 8(sp)
            lw a1, 4(sp)
            lw a2, 0(sp)
            addi sp,sp,16
            ret
        if2:
            la t0, buffer
            add t0,t0,a2
            lb t1, oc
            sb t1, 0(t0)
            addi sp,sp,-16
            sw ra, 12(sp)
            sw a0,8(sp)
            sw a1,4(sp)
            sw a2,0(sp)
            addi a0,a0,-1
            addi a2,a2,1
            jal ra, print
            lw ra, 12(sp)
            lw a0, 8(sp)
            lw a1, 4(sp)
            lw a2, 0(sp)
            addi sp,sp,16
            bgt a1,a0,if3
            ret
        base:
            addi sp,sp,-16
            sw a0, 0(sp)
            sw a1, 4(sp)
            sw a2, 8(sp)
            sw ra, 12(sp)
            li a0, 1 # file descriptor (stdout)
            la a1, buffer # address of string
            lw a2, n
            slli a2,a2,1
            addi a2,a2,1
            li a7, 64 # syscall number for write
            ecall
            li a0, 1
            la a1, newline
            li a2, 1
            li a7, 64
            ecall
            lw a0, 0(sp)
            lw a1, 4(sp)
            lw a2, 8(sp)
            lw ra, 12(sp)
            addi sp,sp,16
            ret
