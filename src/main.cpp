#include <Arduino.h>

extern "C" int ia_enemigo(int pos_jugador, int pos_enemigo, int* nueva_pos);

const char* nombreEstado(int estado) {
  if (estado == 0) return "VIGILANDO";
  if (estado == 1) return "PERSIGUIENDO";
  if (estado == 2) return "ATACANDO!";
  return "DESCONOCIDO";
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  int jugador_x = 20;
  int enemigo_x = 8;

  Serial.println("=== SIMULACION DE IA EN ENSAMBLADOR ===");

  for (int frame = 1; frame <= 10; frame++) {
    // En el frame 3, el jugador se acerca un poco al enemigo
    if (frame == 3) {
      jugador_x = 15;
      Serial.println(">> El jugador se movio a X = 15");
    }

    int estado = ia_enemigo(jugador_x, enemigo_x, &enemigo_x);

    Serial.print("Frame ");
    Serial.print(frame);
    Serial.print(" | Jugador X: ");
    Serial.print(jugador_x);
    Serial.print(" | Enemigo X: ");
    Serial.print(enemigo_x);
    Serial.print(" | IA: ");
    Serial.println(nombreEstado(estado));

    delay(500);
  }
}

void loop() {
}