.section .text
.global dividir_con_residuo

// Parámetros de entrada desde C++:
//   a2 -> Dividendo (ej. 23)
//   a3 -> Divisor   (ej. 4)
//   a4 -> Puntero (dirección de memoria donde vive la variable 'residuo' en C++)
// Registro de trabajo:
//   a5 -> Cociente  (empieza en 0)

dividir_con_residuo:
    entry   sp, 32

    // 1. Protección contra división entre cero
    beqz    a3, division_por_cero

    // 2. Inicializar el cociente en 0
    movi    a5, 0

bucle_div:
    // 3. Si el dividendo (a2) es menor que el divisor (a3), terminamos.
    //    En este instante, lo que sobra en 'a2' es el RESIDUO.
    blt     a2, a3, fin_div

    // 4. Restar divisor al dividendo y sumar 1 al cociente
    sub     a2, a2, a3      // a2 = a2 - a3
    addi    a5, a5, 1       // a5 = a5 + 1 (cociente++)
    j       bucle_div

fin_div:
    // 5. Escribir el residuo (32 bits) directamente en la dirección apuntada por a4
    s32i    a2, a4, 0

    // 6. Mover el cociente a 'a2' para retornarlo a C++
    mov     a2, a5
    retw

division_por_cero:
    movi    a5, 0
    s32i    a5, a4, 0       // Dejamos el residuo en 0 por seguridad
    movi    a2, -1          // Retornamos -1 como código de error
    retw