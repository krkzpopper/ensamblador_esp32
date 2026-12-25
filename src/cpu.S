.section .text
.global ejecutar_cpu

// Parámetro de entrada desde C++:
//   a2 -> Puntero al inicio de la memoria RAM (uint8_t* ram)
// Registros internos de nuestra CPU simulada:
//   a3 -> PC (Program Counter)
//   a4 -> Registro A (Acumulador)
//   a8 -> Registro B (Nuevo registro)
// Registros temporales del ESP32:
//   a5 -> Dirección real en memoria (base + índice)
//   a6 -> Opcode leído
//   a7 -> Operando o constante de comparación

ejecutar_cpu:
    entry   sp, 32

    movi    a3, 0               // PC = 0
    movi    a4, 0               // Registro A = 0
    movi    a8, 0               // Registro B = 0

// ==========================================
// 1. FETCH
// ==========================================
ciclo_fetch:
    add     a5, a2, a3          // a5 = &RAM[PC]
    l8ui    a6, a5, 0           // a6 = opcode
    addi    a3, a3, 1           // PC++

// ==========================================
// 2. DECODE
// ==========================================
    beqz    a6, op_halt         // 0x00 -> HALT

    movi    a7, 1
    beq     a6, a7, op_load_a   // 0x01 -> LOAD_A <val>

    movi    a7, 2
    beq     a6, a7, op_add_a    // 0x02 -> ADD_A <val>

    movi    a7, 3
    beq     a6, a7, op_sub_a    // 0x03 -> SUB_A <val>

    movi    a7, 4
    beq     a6, a7, op_load_b   // 0x04 -> LOAD_B <val>

    movi    a7, 5
    beq     a6, a7, op_add_ab   // 0x05 -> ADD_AB

    movi    a7, 6
    beq     a6, a7, op_store_a  // 0x06 -> STORE_A <dir>

    movi    a7, 7
    beq     a6, a7, op_load_mem // 0x07 -> LOAD_A_MEM <dir>

    j       op_halt             // Opcode desconocido -> detener

// ==========================================
// 3. EXECUTE
// ==========================================
op_load_a:
    add     a5, a2, a3
    l8ui    a4, a5, 0           // A = RAM[PC]
    addi    a3, a3, 1
    j       ciclo_fetch

op_add_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    add     a4, a4, a7          // A = A + operando
    j       ciclo_fetch

op_sub_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    sub     a4, a4, a7          // A = A - operando
    j       ciclo_fetch

// --- NUEVAS INSTRUCCIONES ---
op_load_b:
    add     a5, a2, a3
    l8ui    a8, a5, 0           // B = RAM[PC]
    addi    a3, a3, 1
    j       ciclo_fetch

op_add_ab:
    add     a4, a4, a8          // A = A + B (no lee otro byte, ni avanza PC)
    j       ciclo_fetch

op_store_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0           // a7 = dirección destino (ej. 20)
    addi    a3, a3, 1           // PC++
    add     a5, a2, a7          // a5 = &RAM[dir]
    s8i     a4, a5, 0           // RAM[dir] = A (escribe 1 byte en RAM)
    j       ciclo_fetch

op_load_mem:
    add     a5, a2, a3
    l8ui    a7, a5, 0           // a7 = dirección origen (ej. 20)
    addi    a3, a3, 1           // PC++
    add     a5, a2, a7          // a5 = &RAM[dir]
    l8ui    a4, a5, 0           // A = RAM[dir]
    j       ciclo_fetch

op_halt:
    mov     a2, a4              // Retornar el valor final de A
    retw