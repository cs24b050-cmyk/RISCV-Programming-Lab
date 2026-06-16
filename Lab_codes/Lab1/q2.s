.data
array: .word 10,10,10,10,10
size: .word 5

.text
.global main

main :
    la t0, array
    lw t1, size
    li t2, 0

loop :
    beq t2,t1,end
    li t3, 0
    and t3,t2,1
    addi t2,t2,1
    li t5,0
    beq t3,t5,ADD
    lw t4, 0(t0)
    addi t4,t4,-1
    sw t4, 0(t0)
    addi t0,t0,4
    j loop
    ADD:
        lw t6,0(t0)
        addi t6,t6,1
        sw t6,0(t0)
        addi t0,t0,4
        j loop
    
end:
    li a7,91
    ecall
