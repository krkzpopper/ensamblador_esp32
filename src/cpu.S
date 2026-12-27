.section .text
.global sumar_con_compuertas
.global verificar_colision

// ==========================================================
// FUNCIÓN 1: Sumar dos números usando SOLO compuertas lógicas
// Parámetros:
//   a2 -> número A
//   a3 -> número B (luego guardará el acarreo)
// Registro de trabajo:
//   a4 -> acarreo temporal (A AND B)
// ==========================================================
.align 4
sumar_con_compuertas:
    entry   sp, 32

bucle_alu:
    beqz    a3, fin_suma        // Si ya no hay acarreo (b == 0), terminamos

    and     a4, a2, a3          // a4 = A & B  (detectar dónde se genera acarreo)
    xor     a2, a2, a3          // a2 = A ^ B  (suma bit a bit sin acarreo)
    slli    a3, a4, 1           // a3 = a4 << 1 (mover el acarreo a la siguiente columna)

    j       bucle_alu

fin_suma:
    retw                        // Retorna la suma final en a2

// ==========================================================
// FUNCIÓN 2: Máscara de Colisiones para Videojuegos (Bitmask)
// Parámetros:
//   a2 -> capa del objeto (ej. 0b00000100 = Bala)
//   a3 -> máscara de colisión del objetivo (ej. qué capas le hacen daño)
// Retorno en a2:
//   0 = NO chocan (se atraviesan) | distinto de 0 = SÍ chocan
// ==========================================================
.align 4
verificar_colision:
    entry   sp, 32
    and     a2, a2, a3          // 1 sola compuerta AND decide la colisión
    retw