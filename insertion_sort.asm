.data
    array:  .double 12.3, 2.4, 9.8, 1.0, 5.5, 4.2
    size:   .word 6

.text
main:
    daddi r12, r0, size
    lwu   r10, 0(r12)        ; r10 = Tamanho do vetor (N)
    
    ; Começamosdc1o segundo elemento
    daddi r1, r0, 1          ; r1 = i = 1

outer_loop:
    beq   r1, r10, end       ; Se i == N, fim
    
    ; Carrega key = array[i]
    dsll  r4, r1, 3          ; r4 = i * 8
    daddi r5, r0, array
    dadd  r5, r5, r4
    ldc1   f2, 0(r5)          ; f2 = key (o valor a ser inserido)
    
    ; Configura j = i - 1
    daddi r2, r1, -1         ; r2 = j

inner_loop:
    ; Se j < 0, sai do inner loop
    slti  r13, r2, 0         ; r13 = 1 se r2 < 0
    bne   r13, r0, insert        ; Se r13 != 0, pula para inserção
    
    ; Carrega array[j]
    dsll  r6, r2, 3          ; r6 = j * 8
    daddi r7, r0, array
    dadd  r7, r7, r6
    ldc1  f4, 0(r7)          ; f4 = array[j]
    
    ; Compara: se array[j] <= key, não precisa "puxar" mais nada
	c.lt.d 0,f4,f2      ; f4 < f2 ?
	bc1t   0,insert

	c.lt.d 0,f4,f2      ; f4 == f2 ?
	bc1t   0,insert
    
    ; Shift: array[j+1] = array[j]
    sdc1   f4, 8(r7)          ; Salva f4 no próximo slot (+8 bytesdc1o atual)
    
    daddi r2, r2, -1         ; j--
    j     inner_loop

insert:
    ; array[j+1] = key
    daddi r8, r2, 1          ; r8 = j + 1
    dsll  r8, r8, 3          ; r8 = (j + 1) * 8
    daddi r9, r0, array
    dadd  r9, r9, r8
    sdc1   f2, 0(r9)          ; Insere a key na posição correta
    
    daddi r1, r1, 1          ; i++
    j     outer_loop

end:
    halt
