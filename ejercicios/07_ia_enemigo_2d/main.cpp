#include <Arduino.h>

extern "C" int ia_enemigo_2d(int jx, int jy, int* ex, int* ey);

const char* nombreEstado(int estado) {
  if (estado == 0) return "VIGILANDO";
  if (estado == 1) return "PERSIGUIENDO";
  if (estado == 2) return "ATACANDO!";
  return "DESCONOCIDO";
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  int jugador_x = 20, jugador_y = 20;
  int enemigo_x = 10, enemigo_y = 10;

  Serial.println("=== SIMULACION DE IA 2D EN ENSAMBLADOR ===");

  for (int frame = 1; frame <= 8; frame++) {
    // En el frame 3, el jugador entra en el radio de detección (d^2 = 61 <= 100)
    if (frame == 3) {
      jugador_x = 16;
      jugador_y = 15;
      Serial.println(">> El jugador se movio a (16, 15)");
    }

    int estado = ia_enemigo_2d(jugador_x, jugador_y, &enemigo_x, &enemigo_y);

    Serial.print("Frame ");
    Serial.print(frame);
    Serial.print(" | Jugador (");
    Serial.print(jugador_x);
    Serial.print(",");
    Serial.print(jugador_y);
    Serial.print(") | Enemigo (");
    Serial.print(enemigo_x);
    Serial.print(",");
    Serial.print(enemigo_y);
    Serial.print(") | IA: ");
    Serial.println(nombreEstado(estado));

    delay(500);
  }
}

void loop() {
}