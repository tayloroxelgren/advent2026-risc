# All code in this file was handcoded by me
# Probably why it sucks

.data

input:
    .incbin "input.txt"
input_end:

    .text
    .global _start
_start:
    la x2, _stack_top # Sets stackpointer that linker setup
    call iterateInput
    ebreak



iterateInput:
    # counter
    la t0,input
    la t6,input_end
    getinput:
    addi x2,x2,-4
    #loads data into reg
    lb t1,0(t0)
    sb t1,0(x2)
    addi t0,t0,1
    # jumps back
    blt t0,t6, getinput
    ret