.data
# n =1,23,345,6789
n: .word 345
result: .word 0
max: .double 0
min: .double 0

.text
.global main

main:
    la t0, result
    lw a0, n
    la t1, max
    sd sp, 0(t1)
    la t2, min
    sd sp, 0(t2)
    jal ra, sum
    #assume result is in a0 and store it in result i.e 0(t0)
    sw a0, 0(t0)
    ld t1, max
    ld t2, min
    sub a1,t1,t2
    li a7, 93
    ecall

    sum:
        li t1, 10
        blt a0,t1,base
        addi sp,sp,-8
        ld t2, min
        blt sp,t2,A
        sw ra, 4(sp)
        rem t2,a0,t1
        sw t2, 0(sp)
        div a0,a0,t1
        jal ra, sum
        lw ra, 4(sp)
        lw t3, 0(sp)
        add a0,a0,t3
        addi sp,sp,8
        ret
        base:
            ret
    A:
        la t2, min
        sd sp, 0(t2)
        sw ra, 4(sp)
        rem t2,a0,t1
        sw t2, 0(sp)
        div a0,a0,t1
        jal ra, sum
        lw ra, 4(sp)
        lw t3, 0(sp)
        add a0,a0,t3
        addi sp,sp,8
        ret
