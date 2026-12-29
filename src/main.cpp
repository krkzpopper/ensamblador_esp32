#include <Arduino.h>

extern "C" int fp_sumar(int a, int b);
extern "C" int fp_multiplicar(int a, int b);

// Funciones auxiliares SOLO para convertir al mostrar en consola
int aPuntoFijo(float valor) {
  return (int)(valor * 256.0f);
}

float aFloat(int fp) {
  return fp / 256.0f;
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  Serial.println("=== ARITMETICA DE PUNTO FIJO (Q24.8) EN ENSAMBLADOR ===");

  // Prueba 1: Suma con decimales (1.5 + 2.25 = 3.75)
  int a = aPuntoFijo(1.5f);   // 384
  int b = aPuntoFijo(2.25f);  // 576
  int res_suma = fp_sumar(a, b);

  Serial.print("1.5 + 2.25 = ");
  Serial.print(aFloat(res_suma), 4);
  Serial.print("  (Entero interno Q24.8: ");
  Serial.print(res_suma);
  Serial.println(")");

  // Prueba 2: Multiplicación positiva (2.5 * 1.5 = 3.75)
  int c = aPuntoFijo(2.5f);   // 640
  int res_mult = fp_multiplicar(c, a);

  Serial.print("2.5 * 1.5  = ");
  Serial.print(aFloat(res_mult), 4);
  Serial.print("  (Entero interno Q24.8: ");
  Serial.print(res_mult);
  Serial.println(")");

  // Prueba 3: Multiplicación negativa (-1.5 * 2.0 = -3.0)
  // Demuestra por qué usamos 'srai' (respeta el signo)
  int neg = aPuntoFijo(-1.5f);
  int dos = aPuntoFijo(2.0f);
  int res_neg = fp_multiplicar(neg, dos);

  Serial.print("-1.5 * 2.0 = ");
  Serial.println(aFloat(res_neg), 4);

  // Prueba 4: Aplicación real (Fricción de un personaje en un videojuego)
  // Velocidad inicial = 4.0 px/frame, fricción = 0.75 por frame
  int velocidad = aPuntoFijo(4.0f);
  int friccion  = aPuntoFijo(0.75f);

  Serial.println("\n--- Simulacion de frenado (Friccion = 0.75) ---");
  for (int frame = 1; frame <= 5; frame++) {
    velocidad = fp_multiplicar(velocidad, friccion);
    Serial.print("Frame ");
    Serial.print(frame);
    Serial.print(" | Velocidad: ");
    Serial.println(aFloat(velocidad), 4);
  }
}

void loop() {
}