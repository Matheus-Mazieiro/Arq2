.data
vetor: .word 1,2,3,4,5,6,7,8,9,10
n:     .word 10

.text
.globl main
main:
    la s0, vetor      # ponteiro para vetor
    lw s1, n          # tamanho do vetor
    li s2, 0          # índice (Thread A)
    li s3, 0          # contador pares (Thread A)

    li s4, 0          # acumulador soma (Thread B)
    li s5, 1          # contador (Thread B)
    li s6, 0          # flag Thread B (0 = não executou, 1 = já executou)

main_loop:
    # --- Thread A: parte 1 (prepara acesso à memória) ---
    bge s2, s1, end_program
    lw t1, 0(s0)           # <<< acesso à memória "lento"
    jal ra, SalvarContexto

    # --- Thread B: executa apenas 1 vez ---
    li t0, 1         
    beq s6, t0, skip_thread_b_code # Pula o código de B se já tiver executado

    # Se não pulou, executa a lógica e imprime o resultado de B
thread2_loop:
    li t0, 101
    bge s5, t0, thread2_done
    add s4, s4, s5
    addi s5, s5, 1
    j thread2_loop
thread2_done:
    # imprimir soma Thread B
    li a7, 1        # syscall print integer
    mv a0, s4
    ecall
    # pular linha
    li a7, 11
    li a0, 10
    ecall

skip_thread_b_code:
    # --- Restaura o contexto e continua Thread A ---
    jal ra, RestaurarContexto
    
    # Flag para evitar refazer thread B
    li s6, 1

    addi s0, s0, 4
    addi s2, s2, 1
    andi t2, t1, 1
    bne t2, x0, continue_loop
    addi s3, s3, 1

continue_loop:
    j main_loop

###########################################
# Encerramento Thread A
###########################################
end_program:
    # imprimir contador de pares (Thread A)
    li a7, 1
    mv a0, s3
    ecall

    # pular linha
    li a7, 11
    li a0, 10
    ecall

    # fim
    li a7, 10
    ecall

###########################################
# Salvar/Restaurar Contexto (sem alterações)
###########################################
SalvarContexto:
      addi sp, sp, -116
      sw x3, 112(sp)
      sw x4, 108(sp)
      sw x5, 104(sp)
      sw x6, 100(sp)
      sw x7, 96(sp)
      sw x8, 92(sp)
      sw x9,88(sp)
      sw x10,84(sp)
      sw x11,80(sp)
      sw x12,76(sp)
      sw x13,72(sp)
      sw x14,68(sp)
      sw x15,64(sp)
      sw x16,60(sp)
      sw x17,56(sp)
      sw x18,52(sp)
      sw x19,48(sp)
      sw x20,44(sp)
      sw x21,40(sp)
      sw x22,36(sp)
      sw x23,32(sp)
      sw x24,28(sp)
      sw x25,24(sp)
      sw x26,20(sp)
      sw x27,16(sp)
      sw x28,12(sp)
      sw x29,8(sp)
      sw x30,4(sp)
      sw x31,0(sp)
      ret

RestaurarContexto:
      lw x31, 0(sp)
      lw x30, 4(sp)
      lw x29, 8(sp)
      lw x28, 12(sp)
      lw x27, 16(sp)
      lw x26, 20(sp)
      lw x25, 24(sp)
      lw x24, 28(sp)
      lw x23, 32(sp)
      lw x22, 36(sp)
      lw x21, 40(sp)
      lw x20, 44(sp)
      lw x19, 48(sp)
      lw x18, 52(sp)
      lw x17, 56(sp)
      lw x16, 60(sp)
      lw x15, 64(sp)
      lw x14, 68(sp)
      lw x13, 72(sp)
      lw x12, 76(sp)
      lw x11, 80(sp)
      lw x10, 84(sp)
      lw x9,  88(sp)
      lw x8,  92(sp)
      lw x7,  96(sp)
      lw x6, 100(sp)
      lw x5, 104(sp)
      lw x4, 108(sp)
      lw x3, 112(sp)
      addi sp, sp, 116
      ret