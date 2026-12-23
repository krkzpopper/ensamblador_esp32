#include <Arduino.h>

extern "C" int probar_ram(int direccion, int valor);

void setup() {
  Serial.begin(115200);
  delay(1000);

  int dir = 5;    // Queremos guardar el dato en la posición 5 de nuestra RAM
  int dato = 42;  // El byte que vamos a escribir

  int resultado = probar_ram(dir, dato);

  Serial.print("Guardado en RAM[");
  Serial.print(dir);
  Serial.print("] el valor: ");
  Serial.println(dato);

  Serial.print("Leido de RAM + 10 en ensamblador: ");
  Serial.println(resultado);
}

void loop() {
}