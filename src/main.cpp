#include <Arduino.h>

extern "C" int ejecutar_cpu(uint8_t* ram);

void setup() {
  Serial.begin(115200);
  delay(1000);

  // Programa escrito en el código máquina de TU propia CPU:
  //   0x01, 10  -> LOAD_A 10   (A = 10)
  //   0x02, 25  -> ADD_A  25   (A = 10 + 25 = 35)
  //   0x03, 5   -> SUB_A  5    (A = 35 - 5 = 30)
  //   0x00      -> HALT        (Detener y devolver A)
  uint8_t programa[] = {
    0x01, 10,
    0x02, 25,
    0x03, 5,
    0x00
  };

  int resultado_A = ejecutar_cpu(programa);

  Serial.print("Programa finalizado. Valor en Registro A: ");
  Serial.println(resultado_A);
}

void loop() {
}