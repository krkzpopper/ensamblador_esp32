#include <Arduino.h>

extern "C" int sumar_con_compuertas(int a, int b);
extern "C" int verificar_colision(int capa_objeto, int mascara_objetivo);

// Definimos nuestras capas del videojuego usando 1 bit por capa (potencias de 2)
const int CAPA_JUGADOR  = 0b0001; // Bit 0 (1)
const int CAPA_PARED    = 0b0010; // Bit 1 (2)
const int CAPA_ENEMIGO  = 0b0100; // Bit 2 (4)
const int CAPA_MONEDA   = 0b1000; // Bit 3 (8)

void setup() {
  Serial.begin(115200);
  delay(1000);

  // --- PRUEBA 1: ALU con compuertas lógicas ---
  int x = 19, y = 23;
  int suma = sumar_con_compuertas(x, y);
  Serial.print("ALU por compuertas (19 + 23): ");
  Serial.println(suma);

  // --- PRUEBA 2: Máscaras de colisión ---
  // Un enemigo fantasma atraviesa paredes, pero SÍ choca con Jugador y Enemigos
  // Usamos OR (|) para combinar las capas que queremos activar en la máscara
  int mascara_fantasma = CAPA_JUGADOR | CAPA_ENEMIGO; // 0b0101

  int choca_pared   = verificar_colision(CAPA_PARED, mascara_fantasma);
  int choca_jugador = verificar_colision(CAPA_JUGADOR, mascara_fantasma);

  Serial.print("¿Fantasma choca con Pared?   ");
  Serial.println(choca_pared ? "SI" : "NO");

  Serial.print("¿Fantasma choca con Jugador? ");
  Serial.println(choca_jugador ? "SI" : "NO");
}

void loop() {
}