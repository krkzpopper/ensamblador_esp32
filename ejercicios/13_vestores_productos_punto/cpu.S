.section .text
.global producto_punto_vision

// Parámetros de entrada desde C++ (6 registros: a2..a7):
//   a2 -> fx  (dirección X hacia donde mira el enemigo)
//   a3 -> fy  (dirección Y hacia donde mira el enemigo)
//   a4 -> ex  (posición X del enemigo)
//   a5 -> ey  (posición Y del enemigo)
//   a6 -> jx  (posición X del jugador)
//   a7 -> jy  (posición Y del jugador)
// Retorno en a2:
//   El valor del producto punto (> 0 enfrente, == 0 costado, < 0 espalda)

.align 4
producto_punto_vision:
    entry   sp, 32

    // 1. Calcular el vector desde el enemigo hacia el jugador: D = Jugador - Enemigo
    sub     a8, a6, a4          // a8 = dx = jx - ex
    sub     a9, a7, a5          // a9 = dy = jy - ey

    // 2. Calcular el Producto Punto: (fx * dx) + (fy * dy)
    mull    a10, a2, a8         // a10 = fx * dx
    mull    a11, a3, a9         // a11 = fy * dy
    add     a2, a10, a11        // a2 = (fx * dx) + (fy * dy)

    retw