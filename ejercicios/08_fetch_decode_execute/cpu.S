.section .text
.global ejecutar_cpu

// Parámetro de entrada desde C++:
//   a2 -> Puntero al inicio de la memoria RAM (uint8_t* ram)
// Registros internos de nuestra CPU simulada:
//   a3 -> PC (Program Counter, empieza en la dirección 0)
//   a4 -> Registro A (Acumulador de nuestra CPU, empieza en 0)
// Registros temporales de trabajo del ESP32:
//   a5 -> Dirección real en memoria (base + PC)
//   a6 -> Opcode (instrucción leída)
//   a7 -> Operando o constante de comparación

ejecutar_cpu:
    entry   sp, 32

    movi    a3, 0               // PC = 0
    movi    a4, 0               // Registro A = 0

// ==========================================
// 1. FETCH (Buscar la siguiente instrucción)
// ==========================================
ciclo_fetch:
    add     a5, a2, a3          // a5 = dirección de RAM[PC]
    l8ui    a6, a5, 0           // a6 = leer byte (opcode) desde RAM[PC]
    addi    a3, a3, 1           // PC++ (apuntar al siguiente byte)

// ==========================================
// 2. DECODE (Decodificar qué instrucción es)
// ==========================================
    beqz    a6, op_halt         // Si opcode == 0x00 -> HALT

    movi    a7, 1
    beq     a6, a7, op_load_a   // Si opcode == 0x01 -> LOAD_A

    movi    a7, 2
    beq     a6, a7, op_add_a    // Si opcode == 0x02 -> ADD_A

    movi    a7, 3
    beq     a6, a7, op_sub_a    // Si opcode == 0x03 -> SUB_A

    j       op_halt             // Si llega un opcode desconocido, detener por seguridad

// ==========================================
// 3. EXECUTE (Ejecutar la instrucción)
// ==========================================
op_load_a:
    add     a5, a2, a3          // Leer el argumento (siguiente byte)
    l8ui    a4, a5, 0           // A = RAM[PC]
    addi    a3, a3, 1           // PC++
    j       ciclo_fetch         // Volver al inicio del ciclo

op_add_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0           // a7 = operando en RAM[PC]
    addi    a3, a3, 1           // PC++
    add     a4, a4, a7          // A = A + operando
    j       ciclo_fetch

op_sub_a:
    add     a5, a2, a3
    l8ui    a7, a5, 0           // a7 = operando en RAM[PC]
    addi    a3, a3, 1           // PC++
    sub     a4, a4, a7          // A = A - operando
    j       ciclo_fetch

op_halt:
    mov     a2, a4              // Devolver el valor final del Registro A en a2
    retw