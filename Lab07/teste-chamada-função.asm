.data

str2:
        .asciz  "executou f2 \n"

str1:
        .asciz  "executou f1 \n"

strmain:
        .asciz  "executou main \n"


.text

main:                                   # @main
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
        li      a0, 0
        sw      a0, -16(s0)                     # 4-byte Folded Spill
        sw      a0, -12(s0)
        call    rf1
       
       #call    printf
        la a0, strmain
        li a7, 4
        ecall
        
        lw      a0, -16(s0)                     # 4-byte Folded Reload
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        
        li a7, 10
        ecall

rf1:                                 
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
        call    rf2
        
        #call    printf
        la a0, str1
        li a7, 4
        ecall
        
        li      a0, 0
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        ret


rf2:                                 
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
       
         #call    printf
        la a0, str2
        li a7, 4
        ecall
        
        li      a0, 0
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        ret
