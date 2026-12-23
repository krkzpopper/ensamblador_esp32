#include <Arduino.h>

extern "C" int sumar_hasta_n(int n);

void setup() {
  Serial.begin(115200);
  delay(1000);

  int n = 10;
  int resultado = sumar_hasta_n(n);

  Serial.print("Suma de 1 hasta ");
  Serial.print(n);
  Serial.print(" en ensamblador: ");
  Serial.println(resultado);
}

void loop() {
}