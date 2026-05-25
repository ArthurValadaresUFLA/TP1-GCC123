.data
    ; Vetores de entrada (3 elementos cada)
    vecA:   .double 1.5, 2.0, 3.5
    vecB:   .double 2.0, 1.5, 2.0
    length: .word 3
    result: .double 0.0

.text
main:
    daddi r1, r0, 0          ; r1 = índice i = 0
    daddi r2, r0, length     ; Carrega endereço do tamanho
    lwu   r3, 0(r2)          ; r3 = tamanho do vetor (3)
    
    daddi r4, r0, vecA       ; r4 = ponteiro base para vecA
    daddi r5, r0, vecB       ; r5 = ponteiro base para vecB
    
    ; Inicializa f2 (soma total) com 0.0 subtraindo ele dele mesmo
    sub.d f2, f2, f2         

loop:
    beq   r1, r3, end        ; Se i == tamanho, sai do loop
    
    ; Calcula o offset de memória: offset = i * 8 bytes (tamanho do double)
    dsll  r6, r1, 3          ; r6 = r1 * 8
    
    ; Carrega vecA[i]
    dadd  r7, r4, r6         ; r7 = endereço de vecA + offset
    l.d   f4, 0(r7)          ; f4 = vecA[i]
    
    ; Carrega vecB[i]
    dadd  r8, r5, r6         ; r8 = endereço de vecB + offset
    l.d   f6, 0(r8)          ; f6 = vecB[i]
    
    ; Multiplica e acumula
    mul.d f8, f4, f6         ; f8 = vecA[i] * vecB[i]
    add.d f2, f2, f8         ; sum = sum + f8
    
    ; Incrementa índice e repete
    daddi r1, r1, 1          ; i++
    j     loop               ; Volta pro início do loop

end:
    ; Salva o resultado na memória
    daddi r9, r0, result
    s.d   f2, 0(r9)
    halt                     ; Encerra a execução do EduMIPS64
