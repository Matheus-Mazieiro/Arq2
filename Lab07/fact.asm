#int arg = 7;
#
#int fact(int n) {
#   int c;
#   int result = 1;
# 
#   for(c = 1 ; c <= n ; c++)
#         result = result*c;
# 
#   return result;
#}

.data
        arg: .word   7
        
.text
main:
    lw a0, arg
    jal ra, fact
    jal ra, end
    
fact:
        addi    sp, sp, -32
        sw      ra, 28(sp)
        sw      s0, 24(sp)
        addi    s0, sp, 32
        sw      a0, -12(s0)
        li      a0, 1
        sw      a0, -20(s0)
        sw      a0, -16(s0)
        j       LBB0_1
LBB0_1:
        lw      a1, -16(s0)
        lw      a0, -12(s0)
        blt     a0, a1, LBB0_4
        j       LBB0_2
LBB0_2:
        lw      a0, -20(s0)
        lw      a1, -16(s0)
        mul     a0, a0, a1
        sw      a0, -20(s0)
        j       LBB0_3
LBB0_3:
        lw      a0, -16(s0)
        addi    a0, a0, 1
        sw      a0, -16(s0)
        j       LBB0_1
LBB0_4:
        lw      a0, -20(s0)
        lw      ra, 28(sp)
        lw      s0, 24(sp)
        addi    sp, sp, 32
        ret
        
end:
       li a7, 10
       ecall

    

    
    
    
    
    
    
    
    
    
    
    
    