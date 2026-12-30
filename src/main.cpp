#include <Arduino.h>

extern "C" int colision_aabb(int* cajaA, int* cajaB);

void probarCaso(const char* nombre, int* a, int* b) {
  int choca = colision_aabb(a, b);
  Serial.print(nombre);
  Serial.print(" -> ");
  Serial.println(choca ? "COLISION! (1)" : "Libre (0)");
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  // Caja del Jugador: x=10, y=10, w=16, h=16 (ocupa X: 10..26, Y: 10..26)
  int jugador[4] = { 10, 10, 16, 16 };

  int enemigo_cerca[4] = { 20, 15, 16, 16 }; // Se traslapa en esquina
  int pared_derecha[4] = { 30, 10, 16, 16 }; // Separada en X
  int suelo_abajo[4]   = { 10, 30, 20, 10 }; // Separada en Y
  int moneda_borde[4]  = { 26, 10,  8,  8 }; // Solo roza el borde exacto (26 == 10+16)
  int trampa_dentro[4] = { 14, 14,  4,  4 }; // Completamente dentro del jugador

  Serial.println("=== DETECCION DE COLISIONES AABB EN ENSAMBLADOR ===");

  probarCaso("1. Traslape parcial  ", jugador, enemigo_cerca);
  probarCaso("2. Separado en X     ", jugador, pared_derecha);
  probarCaso("3. Separado en Y     ", jugador, suelo_abajo);
  probarCaso("4. Rozando borde     ", jugador, moneda_borde);
  probarCaso("5. Objeto contenido  ", jugador, trampa_dentro);
}

void loop() {
}