#include <Arduino.h>

// Declaramos la función externa escrita en cpu.S
// extern "C" evita que C++ cambie el nombre de la función al compilar
extern "C" int sumar_en_asm(int a, int b);

void setup() {
  Serial.begin(115200);
  delay(1000);

  int x = 15;
  int y = 27;

  // Aquí el ESP32 salta físicamente a tus instrucciones en ensamblador
  int resultado = sumar_en_asm(x, y);

  Serial.print("Resultado calculado en ensamblador Xtensa: ");
  Serial.println(resultado);
}

void loop() {
  // Vacío por ahora
}