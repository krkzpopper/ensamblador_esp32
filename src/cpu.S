.section .text
.global perceptron_2d

// Parámetros en formato Punto Fijo Q24.8:
//   a2 -> x1    (Entrada 1: Vida del enemigo)
//   a3 -> x2    (Entrada 2: Distancia al jugador)
//   a4 -> w1    (Peso 1)
//   a5 -> w2    (Peso 2)
//   a6 -> bias  (Sesgo)
//   a7 -> ptr_z (Puntero int* para guardar el valor interno z en Q24.8)
// Retorno en a2:
//   1 (ATACAR) si z >= 0 | 0 (HUIR) si z < 0

.align 4
perceptron_2d:
    entry   sp, 32

    // 1. Producto punto en Punto Fijo Q24.8: (w1 * x1) >> 8
    mull    a8, a2, a4          // a8 = x1 * w1
    srai    a8, a8, 8           // ajustar escala Q24.8 conservando signo

    // 2. Segundo término: (w2 * x2) >> 8
    mull    a9, a3, a5          // a9 = x2 * w2
    srai    a9, a9, 8           // ajustar escala Q24.8 conservando signo

    // 3. Suma ponderada + sesgo: z = (w1*x1) + (w2*x2) + bias
    add     a8, a8, a9          // a8 = (w1*x1) + (w2*x2)
    add     a8, a8, a6          // a8 = z

    // 4. Guardar z en la RAM de C++ para depuración
    s32i    a8, a7, 0

    // 5. Función de activación Escalón (Step): si z < 0 -> 0, si z >= 0 -> 1
    bltz    a8, neurona_apagada // Si a8 < 0, saltar a retornar 0
    movi    a2, 1               // z >= 0 -> Activar (1)
    retw

neurona_apagada:
    movi    a2, 0               // z < 0  -> Inactiva (0)
    retw