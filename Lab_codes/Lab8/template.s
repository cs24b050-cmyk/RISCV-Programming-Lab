.section .text
.global main

main:
    # Write code here to jump to supervisor mode 
    li a0, -1
    li a1, 0x1F
    csrw pmpaddr0, a0
    csrw pmpcfg0, a1

    la a0, supervisor
    csrw mepc, a0
    li a1, 0x100      
    csrs medeleg, a1
    
    li a0, 0x800
    csrs mstatus, a0
    mret

supervisor: 
################ Initialize your page tables here ################
    li t0, 0xb2003000
    li t1, 0xb2004000
    srli t1, t1, 2
    ori t1, t1, 0x01
    sd t1, 0(t0)

    li t0, 0xb2004000
    li t1, 0xb2005000     
    srli t1, t1, 2
    ori t1, t1, 0x01
    sd t1, 0(t0)          

    li t1, 0xb2007000     
    srli t1, t1, 2
    ori t1, t1, 0x01
    sd t1, 16(t0)         

    li t0, 0xb2005000
    li t1, 0xb2006000
    srli t1, t1, 2
    ori t1, t1, 0x01
    sd t1, 0(t0)

    li t0, 0xb2007000
    li t1, 0xb2008000
    srli t1, t1, 2
    ori t1, t1, 0x01
    li t2, 3200           
    add t2, t2, t0
    sd t1, 0(t2)

    li t0, 0xb2006000
    li t1, 0xb2001000     
    srli t1, t1, 2
    ori t1, t1, 0xdf      
    sd t1, 0(t0)          

    li t1, 0xb2002000     
    srli t1, t1, 2
    ori t1, t1, 0xdf
    sd t1, 8(t0)          

    # Identity Leaf (0xb2008000) [cite: 77]
    li t0, 0xb2008000
    li t1, 0xb2000000     
    srli t1, t1, 2
    ori t1, t1, 0xcb      
    sd t1, 0(t0)
####################################################################

    # Prepare a jump to user mode [cite: 32]
    li t0, 0xb2003000
    srli t0, t0, 12
    li t1, 9
    slli t1, t1, 60
    or t0, t0, t1
    la t2, satp_config
    sd t0, 0(t2)

    li t0, 0x100
    csrc sstatus, t0

################ DO NOT MODIFY THESE INSTRUCTIONS [cite: 56] ################
    la t1, satp_config
    ld t2, 0(t1)
    sfence.vma zero, zero
    csrrw zero, satp, t2
    sfence.vma zero, zero

    li t4, 0 
    csrrw zero, sepc, t4
    sret
#################################################################### 

.balign 4096
user_code:
# Write user code here that does the following:
    # 1. Initialize four variables var1 , var2 , var3 , var4 in the data section with values 1 , 2 , 3 , 4.
    # 2. The user_code must load these variables into t1 , t2 , t3 , t4 registers
    la t0, var1
    lw t1, 0(t0)
    la t0, var2
    lw t2, 0(t0)
    la t0, var3
    lw t3, 0(t0)
    la t0, var4
    lw t4, 0(t0)   
done:
    j done           
# Don't forget to align the data section and user_code propely.

.section .data 
.balign 4096
var1: .word 1        
var2: .word 2
var3: .word 3
var4: .word 4

.balign 8
satp_config: .dword 0  
# Set appropriate value for satp here.
