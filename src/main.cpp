#include <Arduino.h>

extern "C" int ejecutar_cpu(uint8_t* ram);

void setup() {
  Serial.begin(115200);
  delay(1000);

  // RAM de 32 bytes (0..15 para el programa, 16..31 para variables)
  uint8_t ram[32] = {
    0x01, 15,   // LOAD_A 15       -> A = 15
    0x04, 25,   // LOAD_B 25       -> B = 25
    0x05,       // ADD_AB          -> A = A + B = 40
    0x06, 20,   // STORE_A 20      -> RAM[20] = 40
    0x01, 0,    // LOAD_A 0        -> Borramos A (A = 0) para probar lectura
    0x07, 20,   // LOAD_A_MEM 20   -> A = RAM[20] (recupera 40)
    0x02, 2,    // ADD_A 2         -> A = 40 + 2 = 42
    0x00        // HALT            -> Retorna A (42)
  };

  int resultado_A = ejecutar_cpu(ram);

  Serial.print("Valor guardado por la CPU en RAM[20]: ");
  Serial.println(ram[20]);

  Serial.print("Valor final en Registro A: ");
  Serial.println(resultado_A);
}

void loop() {
}