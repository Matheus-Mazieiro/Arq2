# Function: dot_product
# Arguments:
#   a0 -> Address of vec1
#   a1 -> Address of vec2
#   a2 -> Length of the vectors (number of elements)
# Returns:
#   a0 -> Result (dot product)

.data
N: .word  3
vec1: .word 1,2,3
vec2: .word 4,5,6


.text

la a0, vec1
la a1, vec2
lw a2, N

dot_product:
    li t0, 0            # Initialize result (t0 = 0)
    li t1, 0            # Initialize index i (t1 = 0)

loop:
    bge t1, a2, end     # If i >= length, exit loop

    # Load vec1[i] into t2
    slli t3, t1, 2      # Offset = i * 4 (since floats are 4 bytes)
    add t4, a0, t3      # Address of vec1[i]
    lw t2, 0(t4)        # Load vec1[i]

    # Load vec2[i] into t5
    add t4, a1, t3      # Address of vec2[i]
    lw t5, 0(t4)        # Load vec2[i]

    # Compute product vec1[i] * vec2[i] and add to result
    mul t6, t2, t5      # t6 = vec1[i] * vec2[i]
    add t0, t0, t6      # result += t6

    # Increment index i
    addi t1, t1, 1      # i += 1
    j loop              # Repeat loop

end:
    mv a0, t0           # Move result into a0 (return value)
   
    
    fimPrograma:
    li a7, 10
    ecall

