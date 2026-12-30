#include <Arduino.h>

extern "C" int  intentar_salto(int* cuerpo, int fuerza_salto);
extern "C" void actualizar_fisica(int* cuerpo, int gravedad, int dt, int suelo_y);

int aPuntoFijo(float v) { return (int)(v * 256.0f); }
float aFloat(int fp)    { return fp / 256.0f; }

void setup() {
  Serial.begin(115200);
  delay(1000);

  int suelo_y      = aPuntoFijo(100.0f); // El piso está en Y = 100
  int gravedad     = aPuntoFijo(40.0f);  // Aceleración hacia abajo (+)
  int fuerza_salto = aPuntoFijo(-20.0f); // Impulso hacia arriba (-)
  int dt           = aPuntoFijo(0.1f);   // 0.1 segundos por frame

  // cuerpo = { pos_y, vel_y, en_suelo }
  int cuerpo[3] = { suelo_y, 0, 1 };

  Serial.println("=== SIMULACION DE GRAVEDAD Y SALTO PARABOLICO (Q24.8) ===");

  for (int frame = 1; frame <= 15; frame++) {
    if (frame == 2) {
      int ok = intentar_salto(cuerpo, fuerza_salto);
      Serial.println(ok ? ">> [Frame 2] SALTO EJECUTADO!" : ">> Salto bloqueado");
    }
    if (frame == 5) {
      int ok = intentar_salto(cuerpo, fuerza_salto);
      Serial.println(ok ? ">> Salto ejecutado" : ">> [Frame 5] Intento de salto en el aire BLOQUEADO");
    }

    actualizar_fisica(cuerpo, gravedad, dt, suelo_y);

    float y   = aFloat(cuerpo[0]);
    float vy  = aFloat(cuerpo[1]);
    int altura = (int)(100.0f - y); // Altura visual sobre el suelo

    Serial.print("F");
    if (frame < 10) Serial.print("0");
    Serial.print(frame);
    Serial.print(" | Y:");
    Serial.print(y, 2);
    Serial.print(" | Vy:");
    Serial.print(vy, 2);
    Serial.print(" | Suelo:");
    Serial.print(cuerpo[2]);
    Serial.print(" | |");

    // Barra ASCII que dibuja la altura del salto en el monitor serial
    for (int i = 0; i < altura * 2; i++) Serial.print(" ");
    Serial.println("O");

    delay(150);
  }
}

void loop() {
}