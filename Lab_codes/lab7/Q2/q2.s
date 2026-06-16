.section .data
.global res
.global ans # need to declare as a global variable
ans: .space 40
.section .text
.global decrypt # need to declare as a global variable
decrypt:
# perform decryption over the string cipher_text
mv t0, a1
la t6, ans
loop:
    lb t4, 0(t0)
    beqz t4, end
    mv t2, a0
    li t1, 0
    innerloop:
        lb t5, 0(t2)
        beq t5,t4,write
        addi t2,t2,1
        addi t1,t1,1
        j innerloop
    exit:
    addi t0,t0,1
    j loop
write:
    la s1, res
    add s0,t1,s1
    lb s3, 0(s0)
    sb s3, 0(t6)
    addi t6,t6,1
    addi t0,t0,1
    j loop
end:
ret
