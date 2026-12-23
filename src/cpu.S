.section .text
.global sumar_hasta_n

// Parámetro de entrada:
//   a2 -> Valor de N (ej. 10)
// Registros de trabajo:
//   a3 -> Acumulador (resultado parcial, empieza en 0)
//   a4 -> Contador i (empieza en 1)

sumar_hasta_n:
    entry   sp, 32
    movi    a3, 0           // a3 = 0 (acumulador)
    movi    a4, 1           // a4 = 1 (contador i)

bucle_suma:
    blt     a2, a4, fin     // Si a2 < a4 (es decir, i > N), salta a 'fin'
    add     a3, a3, a4      // a3 = a3 + a4 (acumula i)
    addi    a4, a4, 1       // a4 = a4 + 1  (i++)
    j       bucle_suma      // Salto incondicional al inicio del bucle

fin:
    mov     a2, a3          // Pone el resultado final en a2 para retornarlo
    retw