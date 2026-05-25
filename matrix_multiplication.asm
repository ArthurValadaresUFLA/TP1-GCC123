.data
    ; Matriz A (2x2): [1.0, 2.0; 3.0, 4.0]
    matA: .double 1.0, 2.0, 3.0, 4.0
    ; Matriz B (2x2): [2.0, 0.0; 1.0, 2.0]
    matB: .double 2.0, 0.0, 1.0, 2.0
    ; Matriz C (Resultado 2x2) - 4 espaços de 8 bytes
    matC: .space 32
    
    dim:  .word 2            ; Dimensão da matriz (N = 2)

.text
main:
    daddi r28, r0, dim
    lwu   r10, 0(r28)        ; r10 = N (2)
    
    daddi r1, r0, 0          ; r1 = i = 0

loop_i:
    beq   r1, r10, end       ; Se i == N, fim
    daddi r2, r0, 0          ; r2 = j = 0

loop_j:
    beq   r2, r10, next_i    ; Se j == N, próximo i
    sub.d f10, f10, f10      ; f10 = soma parcial (C[i][j] = 0.0)
    daddi r3, r0, 0          ; r3 = k = 0

loop_k:
    beq   r3, r10, save_c    ; Se k == N, salva elemento em C e vai pro próximo j
    
    ; Cálculo do índice de A: (i * N + k) * 8
    dmul  r4, r1, r10        ; r4 = i * N
    dadd  r4, r4, r3         ; r4 = (i * N) + k
    dsll  r4, r4, 3          ; r4 = r4 * 8
    daddi r5, r0, matA
    dadd  r5, r5, r4
    ldc1   f4, 0(r5)          ; f4 = matA[i][k]

    ; Cálculo do índice de B: (k * N + j) * 8
    dmul  r6, r3, r10        ; r6 = k * N
    dadd  r6, r6, r2         ; r6 = (k * N) + j
    dsll  r6, r6, 3          ; r6 = r6 * 8
    daddi r7, r0, matB
    dadd  r7, r7, r6
    ldc1   f6, 0(r7)          ; f6 = matB[k][j]

    ; Acumula: soma = soma + (A[i][k] * B[k][j])
    mul.d f8, f4, f6
    add.d f10, f10, f8
    
    daddi r3, r3, 1          ; k++
    j     loop_k

save_c:
    ; Cálculo do índice de C: (i * N + j) * 8
    dmul  r8, r1, r10        ; r8 = i * N
    dadd  r8, r8, r2         ; r8 = (i * N) + j
    dsll  r8, r8, 3          ; r8 = r8 * 8
    daddi r9, r0, matC
    dadd  r9, r9, r8
    sdc1   f10, 0(r9)         ; Salva resultado em matC[i][j]
    
    daddi r2, r2, 1          ; j++
    j     loop_j

next_i:
    daddi r1, r1, 1          ; i++
    j     loop_i

end:
    halt
