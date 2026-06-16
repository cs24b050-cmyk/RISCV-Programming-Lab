.data
a: .word 10
b: .word 5
size: .word 5
array: .word 0,0,0,0,0

.text
.global main

main :
    la t0, array
    lw t1, a
    lw t2, b
    lw t3, 0(t0)
    add t3,t1,t2
    sw t3, 0(t0)
    addi t0,t0,4
    sub t3,t1,t2
    sw t3, 0(t0)
    addi t0,t0,4
    and t3,t1,t2
    sw t3, 0(t0)
    addi t0,t0,4
    or t3,t1,t2
    sw t3, 0(t0)
    addi t0,t0,4
    not t1,t1
    xor t3,t1,t2
    sw t3, 0(t0)
    addi t0,t0,4

li a7, 91
ecall
