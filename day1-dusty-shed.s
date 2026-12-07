    .data

n1: .word 57
n2: .word 57
n3: .word 55
n4: .word 57
n5: .word 76
n6: .word 78
n7: .word 57
n8: .word 45
n9: .word 43
n10: .word 78
n11: .word 43
n12: .word 76
n13: .word 43
n14: .word 78
n15: .word 57
n16: .word 45
n17: .word 57
n18: .word 76
n19: .word 43
n20: .word 43
n21: .word 76

alabel: .word 1


    .text
    .global _start
_start:
    lw x1, alabel
    li x4, 123
    addloop: 
        add x3,x3, x1
        bltu x3,x4,addloop
    ebreak