.section .data
// Aquí declaramos nuestra "RAM simulada" de 16 bytes, inicializada en 0.
// La etiqueta 'ram_simulada' apunta a la dirección de memoria del byte 0.
.align 4
ram_simulada:
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

.section .text
.global probar_ram

// Parámetros de entrada desde C++:
//   a2 -> Dirección (índice de 0 a 15 dentro de nuestra RAM)
//   a3 -> Valor (byte de 0 a 255) que queremos guardar en esa dirección

probar_ram:
    entry   sp, 32

    // 1. Obtener la dirección real en el ESP32 donde empieza 'ram_simulada'
    movi    a4, ram_simulada

    // 2. Calcular la dirección exacta: base + índice
    add     a4, a4, a2

    // 3. ESCRIBIR en RAM: guarda el byte más bajo de 'a3' en la dirección [a4 + 0]
    s8i     a3, a4, 0

    // 4. LEER desde RAM: lee el byte guardado en [a4 + 0] y lo pone en 'a5'
    //    (l8ui = Load 8-bit Unsigned Immediate)
    l8ui    a5, a4, 0

    // 5. Demostrar que ya está en un registro sumándole 10 antes de retornarlo
    addi    a2, a5, 10
    retw