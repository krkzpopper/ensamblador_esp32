.section .text
.global entrenar_perceptron
.global predecir_perceptron

// =========================================================================
// FUNCIÓN 1: Entrenar un paso del perceptrón (Forward + Error + Ajuste)
// Parámetros:
//   a2 -> x1         (Q24.8)
//   a3 -> x2         (Q24.8)
//   a4 -> y_esperado (Entero normal: 0 o 1)
//   a5 -> lr         (Tasa de aprendizaje en Q24.8, ej. 64 = 0.25)
//   a6 -> ptr_pesos  (Puntero int* al arreglo [w1, w2, bias] en Q24.8)
// Retorno en a2:
//   El error cometido (0 = acertó, +1 o -1 = se equivocó y corrigió pesos)
// =========================================================================
.align 4
entrenar_perceptron:
    entry   sp, 32

    // 1. Cargar los pesos actuales desde la RAM de C++
    l32i    a7, a6, 0           // a7 = w1
    l32i    a8, a6, 4           // a8 = w2
    l32i    a9, a6, 8           // a9 = bias

    // 2. Calcular z = (w1 * x1) + (w2 * x2) + bias en Punto Fijo Q24.8
    mull    a10, a2, a7         // x1 * w1
    srai    a10, a10, 8         // >> 8
    mull    a11, a3, a8         // x2 * w2
    srai    a11, a11, 8         // >> 8
    add     a10, a10, a11
    add     a10, a10, a9        // a10 = z

    // 3. Función de activación Escalón -> predicción en a11 (0 o 1)
    bltz    a10, pred_cero
    movi    a11, 1
    j       calcular_error

pred_cero:
    movi    a11, 0

calcular_error:
    // 4. Error = y_esperado - predicción (-1, 0, o +1)
    sub     a12, a4, a11
    beqz    a12, fin_entrenar   // Si error == 0, acertó: no tocar pesos

    // 5. Calcular ajuste base: delta = lr * error (sigue en Q24.8)
    mull    a13, a5, a12        // a13 = lr * error

    // Actualizar bias: bias = bias + delta
    add     a9, a9, a13

    // Actualizar w1: w1 = w1 + ((delta * x1) >> 8)
    mull    a14, a13, a2
    srai    a14, a14, 8
    add     a7, a7, a14

    // Actualizar w2: w2 = w2 + ((delta * x2) >> 8)
    mull    a14, a13, a3
    srai    a14, a14, 8
    add     a8, a8, a14

    // 6. Guardar los nuevos pesos en la RAM de C++
    s32i    a7, a6, 0           // pesos[0] = nuevo w1
    s32i    a8, a6, 4           // pesos[1] = nuevo w2
    s32i    a9, a6, 8           // pesos[2] = nuevo bias

fin_entrenar:
    mov     a2, a12             // Retornar el error (-1, 0 o 1)
    retw

// =========================================================================
// FUNCIÓN 2: Solo predecir (para probar la neurona ya entrenada)
// Parámetros: a2 = x1, a3 = x2, a4 = ptr_pesos
// =========================================================================
.align 4
predecir_perceptron:
    entry   sp, 32

    l32i    a7, a4, 0           // w1
    l32i    a8, a4, 4           // w2
    l32i    a9, a4, 8           // bias

    mull    a10, a2, a7
    srai    a10, a10, 8
    mull    a11, a3, a8
    srai    a11, a11, 8
    add     a10, a10, a11
    add     a10, a10, a9

    bltz    a10, ret_cero
    movi    a2, 1
    retw

ret_cero:
    movi    a2, 0
    retw