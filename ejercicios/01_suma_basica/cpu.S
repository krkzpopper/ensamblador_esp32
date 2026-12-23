.section .text
.global sumar_en_asm   // Hace que la función sea visible desde main.cpp

// En la arquitectura Xtensa (con ventana de registros):
// entry sp, 32  -> Reserva espacio en el stack para la llamada
// a2            -> Recibe el primer parámetro (y devuelve el resultado)
// a3            -> Recibe el segundo parámetro

sumar_en_asm:
    entry   sp, 32
    add     a2, a2, a3    // Suma a2 + a3 y guarda el resultado en a2
    retw                  // Retorna el valor en a2 al programa principal