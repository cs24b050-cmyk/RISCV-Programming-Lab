.section .text.init
.global _start
_start:
# 1. Initialize Stack Pointer (sp)
la sp, _stack_top
# 2. Setup Trap Vectors (mtvec)
la t0, mtrap_handler
csrw mtvec, t0
# 3. Prepare transition to User Mode (mstatus and mepc)
li t0, 0x1800
csrc mstatus, t0
la t0, ucode
csrw mepc, t0
# 4. Execute mret to jump to ucode
mret
.section .text
.align 4
mtrap_handler:
# --- Context Saving ---
# Save registers used in ucode. In the ideal case should save all registers.
    addi sp,sp,-8
    sw t0, 0(sp)
    addi sp,sp,-8
    sw t1, 0(sp)
    addi sp,sp,-8
    sw t2, 0(sp)
    addi sp,sp,-8
    sw t3, 0(sp)
    addi sp,sp,-8
    sw t4, 0(sp)
    addi sp,sp,-8
    sw t5, 0(sp)
    addi sp,sp,-8
    sw t6, 0(sp)
# --- Decode mcause ---
    csrr t0, mcause
    li t1, 2
    beq t0,t1,illegal_handler
    li t1, 3
    beq t0,t1,breakpoint_handler
    li t1, 4
    beq t0,t1,loadmis_handler
    li t1, 5
    beq t0,t1,loadacc_handler
    li t1, 8
    beq t0,t1,ecall_handler

# Implement logic to handle causes 2, 3, 4, 5, 8
illegal_handler:
        csrr s9, mtval
        csrr t0, mepc
        addi t0,t0,4
        csrw mepc, t0
        j jump
breakpoint_handler:
        li a0, 0xBEEF
        csrr t0, mepc
        addi t0,t0,4
        csrw mepc, t0
        j jump
ecall_handler:
        li a0, 0xFEED
        csrr t0, mepc
        addi t0,t0,4
        csrw mepc, t0
        j jump
loadmis_handler:
        csrr s10, mtval
        csrr t0, mepc
        addi t0,t0,4
        csrw mepc, t0
        j jump
loadacc_handler:
        csrr s11, mtval
        csrr t0, mepc
        addi t0,t0,4
        csrw mepc, t0
        j jump
# --- Context Restoration ---
jump:
    lw t6, 0(sp)
    addi sp,sp,8
    lw t5, 0(sp)
    addi sp,sp,8
    lw t4, 0(sp)
    addi sp,sp,8
    lw t3, 0(sp)
    addi sp,sp,8
    lw t2, 0(sp)
    addi sp,sp,8
    lw t1, 0(sp)
    addi sp,sp,8
    lw t0, 0(sp)
    addi sp,sp,8
mret


ucode:
    # --- Sequence of Exception Tests ---
    # Trigger exceptions one after another to test your handler logic
    .word 0x00000000
    ebreak
    la t0, ucode
    ld t0, 0(t0)
    li t0, 0x0
    ld t1, 0(t0)
    ecall
    j .

.section .bss
.align 16
_stack_low:
.space 4096
_stack_top:
