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

    #t2 will be accumulator
    add t2,x0,x0

    # new line character
    addi t5,x0,10
    getinput:
    #loads data into reg
    lb t1,0(t0)
    beq t1,t5,newlinecondition
    # Converts to decimal
    addi t1, t1,-48
    beq x0,x0,softwareMultiply10
    finishMultiply:
    add t2,t2,t1
    
    # Updates counter for data address
    addi t0,t0,1
    # jumps back
    blt t0,t6, getinput
    ret
    newlinecondition:
    # Moves stack pointer
    addi x2,x2,-4
    sw t2,0(x2)
    add t2,x0,x0
    # Updates counter for data address
    addi t0,t0,1
    # jumps back
    blt t0,t6, getinput
    ret

softwareMultiply10:
    # Passed in digit
    addi a1,t2,0
    # original digit value
    add a2,a1,x0
    slli a2,a2,1
    slli a1,a1,3
    add t2,a1,a2
    beq x0,x0,finishMultiply