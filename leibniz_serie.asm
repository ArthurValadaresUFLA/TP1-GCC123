.data
    pi_res: .double 0.0
    um:     .double 1.0
    dois:   .double 2.0
    quatro: .double 4.0
    sinal:  .double 1.0      ; Alterna entre 1.0 e -1.0
    denom:  .double 1.0      ; Denominador 1, 3, 5, 7...
    iter:   .word   1000     ; Número de iterações (aumente para mais precisão)

.text
main:
    ; Carrega constantes
    daddi r1, r0, um
    ldc1   f2, 0(r1)          ; f2 = 1.0
    
    daddi r1, r0, dois
    ldc1   f4, 0(r1)          ; f4 = 2.0
    
    daddi r1, r0, sinal
    ldc1   f6, 0(r1)          ; f6 = sinal (1.0)
    
    daddi r1, r0, denom
    ldc1   f8, 0(r1)          ; f8 = denominador (1.0)
    
    sub.d f10, f10, f10      ; f10 = soma acumuldc1a (0.0)
    
    daddi r1, r0, iter
    lwu   r2, 0(r1)          ; r2 = limite de iterações
    daddi r3, r0, 0          ; r3 = contador atual (0)

loop:
    beq   r3, r2, finish     ; Se alcançou iterações, sai do loop
    
    ; termo = sinal / denom
    div.d f12, f6, f8
    
    ; soma = soma + termo
    add.d f10, f10, f12
    
    ; Um jeito seguro de inverter o sinal em MIPS FP:
    sub.d f14, f14, f14      ; f14 = 0.0
    sub.d f6, f14, f6        ; f6 = 0.0 - f6 (Inverteu o sinal)

    ; denom = denom + 2.0
    add.d f8, f8, f4
    
    ; Incrementa contador
    daddi r3, r3, 1
    j     loop

finish:
    ; Multiplica a soma final por 4.0
    daddi r1, r0, quatro
    ldc1   f16, 0(r1)         ; f16 = 4.0
    mul.d f10, f10, f16      ; f10 = f10 * 4.0 (Resultado finaldc1o Pi)
    
    ; Salva na memória
    daddi r1, r0, pi_res
    sdc1   f10, 0(r1)
    
    halt
