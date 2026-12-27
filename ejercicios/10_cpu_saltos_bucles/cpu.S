.section .text
.global ejecutar_cpu

// Parámetro de entrada:
//   a2 -> Puntero al inicio de RAM (uint8_t* ram)
// Registros de nuestra CPU de 8 bits:
//   a3 -> PC (Program Counter)
//   a4 -> Registro A (Acumulador)
//   a8 -> Registro B
// Registros temporales del ESP32:
//   a5 -> Dirección real en memoria
//   a6 -> Opcode leído
//   a7 -> Operando o constante de comparación

ejecutar_cpu:
    entry   sp, 32

    movi    a3, 0               // PC = 0
    movi    a4, 0               // A = 0
    movi    a8, 0               // B = 0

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

    movi    a7, 8
    beq     a6, a7, op_jmp      // 0x08 -> JMP <dir>

    movi    a7, 9
    beq     a6, a7, op_jz       // 0x09 -> JZ <dir>

    j       op_halt             // Opcode desconocido -> detener

// ==========================================
// 3. EXECUTE
// ==========================================
op_load_a:
    add     a5, a2, a3
    l8ui    a4, a5, 0
    addi    a3, a3, 1
    j       ciclo_fetch

op_add_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    add     a4, a4, a7
    j       ciclo_fetch

op_sub_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    sub     a4, a4, a7
    j       ciclo_fetch

op_load_b:
    add     a5, a2, a3
    l8ui    a8, a5, 0
    addi    a3, a3, 1
    j       ciclo_fetch

op_add_ab:
    add     a4, a4, a8
    j       ciclo_fetch

op_store_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    add     a5, a2, a7
    s8i     a4, a5, 0
    j       ciclo_fetch

op_load_mem:
    add     a5, a2, a3
    l8ui    a7, a5, 0
    addi    a3, a3, 1
    add     a5, a2, a7
    l8ui    a4, a5, 0
    j       ciclo_fetch

// --- NUEVAS INSTRUCCIONES DE SALTO ---
op_jmp:
    add     a5, a2, a3          // a5 = &RAM[PC]
    l8ui    a3, a5, 0           // PC = nueva dirección directamente
    j       ciclo_fetch

op_jz:
    add     a5, a2, a3          // a5 = &RAM[PC]
    l8ui    a7, a5, 0           // a7 = dirección destino del salto
    addi    a3, a3, 1           // PC++ (camino normal si NO salta)
    bnez    a4, ciclo_fetch     // Si A != 0, ignora el salto y sigue
    mov     a3, a7              // Si A == 0, cambia PC a la dirección destino
    j       ciclo_fetch

op_halt:
    mov     a2, a4
    retw