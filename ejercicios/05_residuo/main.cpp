#include <Arduino.h>

// El tercer parámetro es un puntero a entero (int*)
extern "C" int dividir_con_residuo(int dividendo, int divisor, int* residuo);

void setup() {
  Serial.begin(115200);
  delay(1000);

  int a = 23;
  int b = 4;
  int residuo = 0; // Aquí escribirá directamente nuestro código en ensamblador

  // Pasamos &residuo (la dirección de memoria de la variable)
  int cociente = dividir_con_residuo(a, b, &residuo);

  Serial.print(a);
  Serial.print(" / ");
  Serial.print(b);
  Serial.print(" = ");
  Serial.print(cociente);
  Serial.print(" (Residuo: ");
  Serial.print(residuo);
  Serial.println(")");
}

void loop() {
}