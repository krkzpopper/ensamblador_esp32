.section .text
.global ia_enemigo

// Parámetros de entrada desde C++:
//   a2 -> pos_jugador       (coordenada X del jugador)
//   a3 -> pos_enemigo       (coordenada X actual del enemigo)
//   a4 -> ptr_nueva_pos     (puntero int* para devolver la nueva posición del enemigo)
// Retorno en a2:
//   El nuevo estado de la IA (0 = Vigilando, 1 = Persiguiendo, 2 = Atacando)

ia_enemigo:
    entry   sp, 32

    // 1. Calcular distancia absoluta: a5 = |pos_jugador - pos_enemigo|
    sub     a5, a2, a3          // a5 = a2 - a3
    abs     a5, a5              // a5 = |a5| (valor absoluto por hardware)

    // 2. Evaluar transiciones del autómata según la distancia
    movi    a6, 3
    blt     a5, a6, estado_atacar     // Si distancia < 3  -> ATACAR

    movi    a6, 11
    blt     a5, a6, estado_perseguir  // Si distancia < 11 -> PERSEGUIR

// --- ESTADO 0: VIGILANDO ---
estado_vigilar:
    movi    a2, 0               // Estado de retorno = 0
    j       guardar_y_salir

// --- ESTADO 1: PERSIGUIENDO ---
estado_perseguir:
    // Decidir hacia qué lado moverse:
    blt     a3, a2, mover_derecha     // Si pos_enemigo < pos_jugador, ir a la derecha
    addi    a3, a3, -1                // Si no, ir a la izquierda (pos_enemigo--)
    j       fin_perseguir

mover_derecha:
    addi    a3, a3, 1                 // pos_enemigo++

fin_perseguir:
    movi    a2, 1               // Estado de retorno = 1
    j       guardar_y_salir

// --- ESTADO 2: ATACANDO ---
estado_atacar:
    movi    a2, 2               // Estado de retorno = 2 (no se mueve, ataca)

// --- GUARDAR POSICIÓN Y RETORNAR ---
guardar_y_salir:
    s32i    a3, a4, 0           // Escribe la nueva pos_enemigo (a3) en la RAM de C++
    retw                        // Retorna el estado actual en a2