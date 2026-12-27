#include <Arduino.h>

extern "C" int ejecutar_cpu(uint8_t* ram);

void setup() {
  Serial.begin(115200);
  delay(1000);

  uint8_t ram[32] = {
    // --- INICIALIZACIÓN ---
    /* [0, 1]   */ 0x01, 0,    // LOAD_A 0
    /* [2, 3]   */ 0x06, 30,   // STORE_A 30    -> resultado = 0
    /* [4, 5]   */ 0x01, 4,    // LOAD_A 4
    /* [6, 7]   */ 0x06, 31,   // STORE_A 31    -> contador = 4

    // --- INICIO DEL BUCLE (Dirección 8) ---
    /* [8, 9]   */ 0x07, 31,   // LOAD_A_MEM 31 -> A = contador
    /* [10, 11] */ 0x09, 24,   // JZ 24         -> Si contador == 0, saltar a fin [24]
    /* [12, 13] */ 0x03, 1,    // SUB_A 1       -> contador = contador - 1
    /* [14, 15] */ 0x06, 31,   // STORE_A 31    -> guardar contador

    /* [16, 17] */ 0x07, 30,   // LOAD_A_MEM 30 -> A = resultado
    /* [18, 19] */ 0x02, 5,    // ADD_A 5       -> resultado = resultado + 5
    /* [20, 21] */ 0x06, 30,   // STORE_A 30    -> guardar resultado
    /* [22, 23] */ 0x08, 8,    // JMP 8         -> volver al inicio del bucle [8]

    // --- FIN DEL PROGRAMA (Dirección 24) ---
    /* [24, 25] */ 0x07, 30,   // LOAD_A_MEM 30 -> cargar resultado final en A
    /* [26]     */ 0x00        // HALT          -> devolver A (20)
  };

  int resultado = ejecutar_cpu(ram);

  Serial.print("Multiplicacion 5 x 4 ejecutada en tu CPU de 8 bits: ");
  Serial.println(resultado);
}

void loop() {
}