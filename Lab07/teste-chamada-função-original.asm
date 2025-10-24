 f2():                                 # @f2()
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
        lui     a0, %hi(.L.str)
        addi    a0, a0, %lo(.L.str)
        lui     a1, %hi(.L.str.1)
        addi    a1, a1, %lo(.L.str.1)
        call    printf
        li      a0, 0
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        ret
f1():                                 # @f1()
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
        call    f2()
        lui     a0, %hi(.L.str)
        addi    a0, a0, %lo(.L.str)
        lui     a1, %hi(.L.str.2)
        addi    a1, a1, %lo(.L.str.2)
        call    printf
        li      a0, 0
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        ret
main:                                   # @main
        addi    sp, sp, -16
        sw      ra, 12(sp)                      # 4-byte Folded Spill
        sw      s0, 8(sp)                       # 4-byte Folded Spill
        addi    s0, sp, 16
        li      a0, 0
        sw      a0, -16(s0)                     # 4-byte Folded Spill
        sw      a0, -12(s0)
        call    f1()
        lui     a0, %hi(.L.str)
        addi    a0, a0, %lo(.L.str)
        lui     a1, %hi(.L.str.3)
        addi    a1, a1, %lo(.L.str.3)
        call    printf
        lw      a0, -16(s0)                     # 4-byte Folded Reload
        lw      ra, 12(sp)                      # 4-byte Folded Reload
        lw      s0, 8(sp)                       # 4-byte Folded Reload
        addi    sp, sp, 16
        ret
.L.str:
        .asciz  "%s"

.L.str.1:
        .asciz  "executou f2 \n"

.L.str.2:
        .asciz  "executou f1 \n"

.L.str.3:
        .asciz  "executou main \n"
