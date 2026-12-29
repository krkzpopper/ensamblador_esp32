#include <Arduino.h>

extern "C" int producto_punto_vision(int fx, int fy, int ex, int ey, int jx, int jy);

void evaluarVision(const char* caso, int fx, int fy, int ex, int ey, int jx, int jy) {
  int dot = producto_punto_vision(fx, fy, ex, ey, jx, jy);

  Serial.print(caso);
  Serial.print(" | Dot = ");
  Serial.print(dot);
  Serial.print(" -> ");

  if (dot > 0) {
    Serial.println("TE VE (Enfrente)");
  } else if (dot == 0) {
    Serial.println("EN EL COSTADO (90 grados)");
  } else {
    Serial.println("SIGILO (A su espalda)");
  }
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  // Enemigo en (10, 10) mirando hacia la DERECHA: vector (1, 0)
  int ex = 10, ey = 10;
  int fx = 1,  fy = 0;

  Serial.println("=== CONO DE VISION CON PRODUCTO PUNTO ===");

  evaluarVision("1. Jugador en (15, 12)", fx, fy, ex, ey, 15, 12); // Derecha (enfrente)
  evaluarVision("2. Jugador en (10, 18)", fx, fy, ex, ey, 10, 18); // Abajo (costado)
  evaluarVision("3. Jugador en (4,  10)", fx, fy, ex, ey,  4, 10); // Izquierda (espalda)
}

void loop() {
}