.section .text
.global estado_encender
.global estado_consultar
.global estado_invertir
.global estado_apagar

// Parámetros para las 4 funciones:
//   a2 -> byte de estado actual del personaje
//   a3 -> máscara del bit (flag) que queremos modificar o leer

// 1. ENCENDER (OR): Activa un estado sin tocar los demás
.align 4
estado_encender:
    entry   sp, 32
    or      a2, a2, a3          // a2 = estado | flag
    retw

// 2. CONSULTAR (AND): Devuelve 0 si está apagado, != 0 si está encendido
.align 4
estado_consultar:
    entry   sp, 32
    and     a2, a2, a3          // a2 = estado & flag
    retw

// 3. INVERTIR / TOGGLE (XOR): Si estaba en 0 pasa a 1; si estaba en 1 pasa a 0
.align 4
estado_invertir:
    entry   sp, 32
    xor     a2, a2, a3          // a2 = estado ^ flag
    retw

// 4. APAGAR (NOT + AND): Fuerza solo el bit de la máscara a 0
.align 4
estado_apagar:
    entry   sp, 32
    movi    a4, -1              // a4 = 0xFFFFFFFF (todos los bits en 1)
    xor     a3, a3, a4          // a3 = ~flag (invierte todos los bits de la máscara)
    and     a2, a2, a3          // a2 = estado & (~flag)
    retw