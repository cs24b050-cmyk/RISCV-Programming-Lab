.data
array1: .word 1,2,3,4,5,6,7,8,9
array2: .word 9,8,7,6,5,4,3,2,1
result: .word 0,0,0,0,0,0,0,0,0
rows: .word 3

.text
.global main

main:
    la t0, array1
    la t6, array2
    la s0, result
    lw t1, rows
    li t2, 0 #i
    A:
        beq t2,t1,end
        li t3, 0 #j
        B:
            li t4, 0 #k
            li t5, 0 # to store the sum
            beq t3,t1,inc2
            C:
                beq t4,t1,inc1
                li a1, 0
                li a2, 0
                mul a1,t2,t1
                add a1,a1,t4
                slli a1,a1,2
                add a1,a1,t0
                mul a2,t4,t1
                add a2,a2,t3
                slli a2,a2,2
                add a2,a2,t6
                li s1, 0
                lw s2, 0(a1)
                lw s3, 0(a2)
                mul s1,s2,s3
                add t5,t5,s1
                addi t4,t4,1
                j C
            inc1:
            addi t3,t3,1
            sw t5, 0(s0)
            addi s0,s0,4
            j B
        inc2:
        addi t2,t2,1
        j A
end :
li a7, 91
ecall


