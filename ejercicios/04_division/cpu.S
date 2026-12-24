.section .text
.global dividir_en_asm

// Parámetros de entrada desde C++:
//   a2 -> Dividendo (ej. 20)
//   a3 -> Divisor   (ej. 4)
// Registros de trabajo:
//   a4 -> Cociente (contador de cuántas veces logramos restar)

dividir_en_asm:
    entry   sp, 32

    // 1. Protección: si el divisor (a3) es 0, saltar a error para evitar bucle infinito
    beqz    a3, division_por_cero

    // 2. Inicializar cociente en 0
    movi    a4, 0

bucle_div:
    // 3. Si el dividendo (a2) es menor que el divisor (a3), terminamos
    blt     a2, a3, fin_div

    // 4. Restar el divisor al dividendo y contar 1
    sub     a2, a2, a3      // a2 = a2 - a3
    addi    a4, a4, 1       // a4 = a4 + 1 (cociente++)
    j       bucle_div       // Repetir el ciclo

fin_div:
    mov     a2, a4          // Poner el cociente en a2 para retornarlo a C++
    retw

division_por_cero:
    movi    a2, -1          // Retornamos -1 como código de error
    retw