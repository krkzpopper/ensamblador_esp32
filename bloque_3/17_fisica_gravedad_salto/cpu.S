.section .text
.global intentar_salto
.global actualizar_fisica

// =========================================================================
// FUNCIÓN 1: Intentar saltar (solo si está tocando el suelo)
// Parámetros:
//   a2 -> ptr_cuerpo    (int* [pos_y, vel_y, en_suelo])
//   a3 -> fuerza_salto  (velocidad negativa en Q24.8, ej. -20.0)
// Retorno en a2:
//   1 si saltó | 0 si estaba en el aire y se ignoró el salto
// =========================================================================
.align 4
intentar_salto:
    entry   sp, 32

    l32i    a4, a2, 8           // a4 = cuerpo[2] (en_suelo)
    beqz    a4, no_puede_saltar // Si en_suelo == 0, está en el aire

    s32i    a3, a2, 4           // cuerpo[1] (vel_y) = fuerza_salto (negativa)
    movi    a5, 0
    s32i    a5, a2, 8           // cuerpo[2] (en_suelo) = 0 (despegó)

    movi    a2, 1               // Retornar 1 (salto ejecutado)
    retw

no_puede_saltar:
    movi    a2, 0               // Retornar 0 (ignorado)
    retw

// =========================================================================
// FUNCIÓN 2: Actualizar física un frame (Integración de Euler + Suelo)
// Parámetros:
//   a2 -> ptr_cuerpo (int* [pos_y, vel_y, en_suelo])
//   a3 -> gravedad   (positiva en Q24.8)
//   a4 -> dt         (delta time en Q24.8, ej. 0.1s)
//   a5 -> suelo_y    (posición Y del suelo en Q24.8)
// =========================================================================
.align 4
actualizar_fisica:
    entry   sp, 32

    // 1. Cargar posición y velocidad actuales desde la RAM
    l32i    a6, a2, 0           // a6 = pos_y
    l32i    a7, a2, 4           // a7 = vel_y

    // 2. Aplicar gravedad: vel_y = vel_y + ((gravedad * dt) >> 8)
    mull    a8, a3, a4
    srai    a8, a8, 8
    add     a7, a7, a8

    // 3. Actualizar posición: pos_y = pos_y + ((vel_y * dt) >> 8)
    mull    a9, a7, a4
    srai    a9, a9, 8
    add     a6, a6, a9

    // 4. Comprobar colisión con el suelo: ¿pos_y >= suelo_y?
    bge     a6, a5, toco_suelo  // Si pos_y >= suelo_y -> frenar caída

    // Sigue en el aire
    movi    a10, 0              // en_suelo = 0
    j       guardar_fisica

toco_suelo:
    mov     a6, a5              // pos_y = suelo_y (no atravesar el piso)
    movi    a7, 0               // vel_y = 0
    movi    a10, 1              // en_suelo = 1

guardar_fisica:
    s32i    a6, a2, 0           // Guardar pos_y
    s32i    a7, a2, 4           // Guardar vel_y
    s32i    a10, a2, 8          // Guardar en_suelo
    retw