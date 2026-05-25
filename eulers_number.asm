.data
    e_res:  .double 0.0
    um:     .double 1.0
    iter:   .word   30       ; 30 iterações são suficientes para precisão máxima do Double

.text
main:
    ; Carrega constantes
    daddi r1, r0, um
    ldc1   f8, 0(r1)          ; f8 = 1.0 (Constante)
    
    ; Inicializa variáveis
    ldc1   f2, 0(r1)          ; f2 = e (Soma total, começa com termo n=0 que é 1.0)
    ldc1   f4, 0(r1)          ; f4 = termo_atual (Começa com 1.0)
    ldc1   f6, 0(r1)          ; f6 = contador n (Começa em 1.0)
    
    ; Configura o loop
    daddi r1, r0, iter
    lwu   r2, 0(r1)          ; r2 = limite de iterações
    daddi r3, r0, 0          ; r3 = i = 0

loop:
    beq   r3, r2, end        ; Se i == iterações, encerra o loop
    
    ; term = term / n
    div.d f4, f4, f6
    
    ; e = e + term
    add.d f2, f2, f4
    
    ; n = n + 1.0
    add.d f6, f6, f8
    
    ; Incrementa índice inteiro e repete
    daddi r3, r3, 1          ; i++
    j     loop

end:
    ; Salva o resultado final na memória
    daddi r4, r0, e_res
    sdc1   f2, 0(r4)
    halt                     ; O resultado em f2 será ~2.718281828459045
