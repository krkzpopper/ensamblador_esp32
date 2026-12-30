.section .text
.global colision_aabb

// Parámetros de entrada desde C++:
//   a2 -> ptr_A (puntero int* a [x, y, w, h] de la caja A)
//   a3 -> ptr_B (puntero int* a [x, y, w, h] de la caja B)
// Offsets en memoria (cada int ocupa 4 bytes):
//   0 -> x | 4 -> y | 8 -> w | 12 -> h
// Retorno en a2:
//   1 = HAY COLISIÓN | 0 = NO CHOCAN

.align 4
colision_aabb:
    entry   sp, 32

    // --- 1. COMPROBAR EJE X (salida rápida si están separadas) ---
    l32i    a4, a2, 0           // a4 = Ax
    l32i    a5, a2, 8           // a5 = Aw
    l32i    a6, a3, 0           // a6 = Bx
    l32i    a7, a3, 8           // a7 = Bw

    add     a8, a4, a5          // a8 = Ax + Aw (borde derecho de A)
    bge     a6, a8, no_chocan   // Si Bx >= Ax + Aw -> A está a la izquierda de B

    add     a8, a6, a7          // a8 = Bx + Bw (borde derecho de B)
    bge     a4, a8, no_chocan   // Si Ax >= Bx + Bw -> A está a la derecha de B

    // --- 2. COMPROBAR EJE Y (solo llegamos aquí si chocan en X) ---
    l32i    a4, a2, 4           // a4 = Ay
    l32i    a5, a2, 12          // a5 = Ah
    l32i    a6, a3, 4           // a6 = By
    l32i    a7, a3, 12          // a7 = Bh

    add     a8, a4, a5          // a8 = Ay + Ah (borde inferior de A)
    bge     a6, a8, no_chocan   // Si By >= Ay + Ah -> A está arriba de B

    add     a8, a6, a7          // a8 = By + Bh (borde inferior de B)
    bge     a4, a8, no_chocan   // Si Ay >= By + Bh -> A está abajo de B

    // Si superó las 4 pruebas, hay intersección en X y en Y
    movi    a2, 1
    retw

no_chocan:
    movi    a2, 0
    retw