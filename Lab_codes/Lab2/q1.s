.data
array: .word 1,3,2,2,7,9,8
size: .word 7

.text
.global main

main:
    la t0, array
    lw t1, size
    li t3, 0
    addi t1,t1,-1
A:
    beq t3,t1,end
    li t4, 0
    lw t6, size
    addi t6,t6,-1
    sub t6,t6,t3
    la t5, array
    addi t3,t3,1
    B:
        beq t4,t6,A
        lw a1, 0(t5)
        lw a2, 4(t5)
        addi t5,t5,4
        addi t4,t4,1
        ble a1,a2,B
        sw a2, (-4)(t5)
        sw a1, 0(t5)
        j B

end :
li a7, 91
ecall
