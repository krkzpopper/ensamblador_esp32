.section .text
.global ia_enemigo_2d

// Parámetros de entrada desde C++:
//   a2 -> jx      (coordenada X del jugador)
//   a3 -> jy      (coordenada Y del jugador)
//   a4 -> ptr_ex  (puntero int* a la X del enemigo)
//   a5 -> ptr_ey  (puntero int* a la Y del enemigo)
// Registros de trabajo:
//   a6 -> ex      (valor actual X del enemigo)
//   a7 -> ey      (valor actual Y del enemigo)
//   a8 -> dx y luego dist^2
//   a9 -> dy y luego dy^2
//  a10 -> constantes de comparación
// Retorno en a2:
//   0 = VIGILANDO, 1 = PERSIGUIENDO, 2 = ATACANDO

ia_enemigo_2d:
    entry   sp, 32

    // 1. Leer las coordenadas actuales del enemigo desde la RAM usando los punteros
    l32i    a6, a4, 0           // a6 = *ptr_ex
    l32i    a7, a5, 0           // a7 = *ptr_ey

    // 2. Calcular distancia euclidiana al cuadrado: dist^2 = (jx - ex)^2 + (jy - ey)^2
    sub     a8, a2, a6          // a8 = dx = jx - ex
    mull    a8, a8, a8          // a8 = dx * dx

    sub     a9, a3, a7          // a9 = dy = jy - ey
    mull    a9, a9, a9          // a9 = dy * dy

    add     a8, a8, a9          // a8 = dist^2 = dx^2 + dy^2

    // 3. Evaluar estados del autómata
    movi    a10, 9              // Radio de ataque^2 = 3^2 = 9
    blt     a8, a10, estado_atacar

    movi    a10, 101            // Radio de visión^2 = 10^2 = 100 (usamos < 101)
    blt     a8, a10, estado_perseguir

// --- ESTADO 0: VIGILANDO ---
estado_vigilar:
    movi    a2, 0
    retw

// --- ESTADO 1: PERSIGUIENDO (Movimiento en X y en Y) ---
estado_perseguir:
    // Mover en eje X hacia el jugador
    beq     a6, a2, mover_y     // Si ex == jx, ya está alineado en X
    blt     a6, a2, x_derecha   // Si ex < jx, sumar 1
    addi    a6, a6, -1          // Si ex > jx, restar 1
    j       mover_y
x_derecha:
    addi    a6, a6, 1

mover_y:
    // Mover en eje Y hacia el jugador
    beq     a7, a3, fin_perseguir // Si ey == jy, ya está alineado en Y
    blt     a7, a3, y_abajo       // Si ey < jy, sumar 1
    addi    a7, a7, -1            // Si ey > jy, restar 1
    j       fin_perseguir
y_abajo:
    addi    a7, a7, 1

fin_perseguir:
    // Guardar las nuevas coordenadas (ex, ey) en la RAM de C++
    s32i    a6, a4, 0
    s32i    a7, a5, 0
    movi    a2, 1               // Estado = PERSIGUIENDO
    retw

// --- ESTADO 2: ATACANDO ---
estado_atacar:
    movi    a2, 2               // Estado = ATACANDO (no modifica posición)
    retw