#include <Arduino.h>

extern "C" int dividir_en_asm(int dividendo, int divisor);

void setup() {
  Serial.begin(115200);
  delay(1000);

  int a = 20;
  int b = 4;

  int resultado = dividir_en_asm(a, b);

  Serial.print(a);
  Serial.print(" / ");
  Serial.print(b);
  Serial.print(" = ");
  Serial.println(resultado);

  // Prueba de seguridad: división entre cero
  int error = dividir_en_asm(20, 0);
  Serial.print("20 / 0 (codigo de error): ");
  Serial.println(error);
}

void loop() {
}