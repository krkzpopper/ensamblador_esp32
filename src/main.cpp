#include <Arduino.h>

extern "C" int perceptron_2d(int x1, int x2, int w1, int w2, int bias, int* ptr_z);

int aPuntoFijo(float v) { return (int)(v * 256.0f); }
float aFloat(int fp)    { return fp / 256.0f; }

void probarEscenario(const char* nombre, float vida, float dist, int w1, int w2, int b) {
  int z_fp = 0;
  int decision = perceptron_2d(aPuntoFijo(vida), aPuntoFijo(dist), w1, w2, b, &z_fp);

  Serial.print(nombre);
  Serial.print(" | Vida: ");
  Serial.print(vida, 1);
  Serial.print(" | Dist: ");
  Serial.print(dist, 1);
  Serial.print(" | z = ");
  Serial.print(aFloat(z_fp), 3);
  Serial.print(" -> ");
  Serial.println(decision == 1 ? "ATACAR (1)" : "HUIR (0)");
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  // Pesos y sesgo del enemigo "Equilibrado" en Q24.8
  int w1   = aPuntoFijo(1.5f);   // Importancia de tener buena vida
  int w2   = aPuntoFijo(-1.0f);  // Penalización por estar lejos
  int bias = aPuntoFijo(-0.25f); // Umbral base

  Serial.println("=== PERCEPTRON EN ENSAMBLADOR (Q24.8) ===");

  probarEscenario("1. Sano y cerca   ", 0.8f, 0.2f, w1, w2, bias);
  probarEscenario("2. Herido y cerca ", 0.2f, 0.2f, w1, w2, bias);
  probarEscenario("3. Medio y lejos  ", 0.6f, 0.8f, w1, w2, bias);
  probarEscenario("4. Full y lejos   ", 1.0f, 0.9f, w1, w2, bias);
}

void loop() {
}