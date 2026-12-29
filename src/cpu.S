.section .text
.global fp_sumar
.global fp_multiplicar

// ==========================================================
// 1. SUMAR en Punto Fijo Q24.8
// Parámetros:
//   a2 -> número A en formato Q24.8
//   a3 -> número B en formato Q24.8
// Retorno en a2: A + B en formato Q24.8
// ==========================================================
.align 4
fp_sumar:
    entry   sp, 32
    add     a2, a2, a3          // (A*256) + (B*256) = (A+B)*256
    retw

// ==========================================================
// 2. MULTIPLICAR en Punto Fijo Q24.8
// Parámetros:
//   a2 -> número A en formato Q24.8
//   a3 -> número B en formato Q24.8
// Retorno en a2: (A * B) en formato Q24.8
// ==========================================================
.align 4
fp_multiplicar:
    entry   sp, 32
    mull    a2, a2, a3          // Multiplica ambos (queda escalado por 256 * 256)
    srai    a2, a2, 8           // Divide entre 256 conservando el signo (>> 8)
    retw