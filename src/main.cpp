#include <Arduino.h>

extern "C" int estado_encender(int estado, int flag);
extern "C" int estado_consultar(int estado, int flag);
extern "C" int estado_invertir(int estado, int flag);
extern "C" int estado_apagar(int estado, int flag);

// Definición de Bitflags (1 bit por estado)
const int FLAG_VIVO       = 0b00001; // Bit 0 (1)
const int FLAG_SUELO      = 0b00010; // Bit 1 (2)
const int FLAG_SALTANDO   = 0b00100; // Bit 2 (4)
const int FLAG_ENVENENADO = 0b01000; // Bit 3 (8)
const int FLAG_ESCUDO     = 0b10000; // Bit 4 (16)

void imprimirEstados(const char* evento, int estado) {
  Serial.print(evento);
  Serial.print(" -> Binario: 0b");
  for (int i = 4; i >= 0; i--) {
    Serial.print((estado >> i) & 1);
  }
  Serial.print(" | Vivo:");
  Serial.print(estado_consultar(estado, FLAG_VIVO) ? "SI" : "NO");
  Serial.print(" Veneno:");
  Serial.print(estado_consultar(estado, FLAG_ENVENENADO) ? "SI" : "NO");
  Serial.print(" Escudo:");
  Serial.println(estado_consultar(estado, FLAG_ESCUDO) ? "SI" : "NO");
}

void setup() {
  Serial.begin(115200);
  delay(1000);

  int jugador = 0; // Empieza en 0b00000

  // 1. Nace el jugador en el suelo (encendemos 2 flags a la vez con OR)
  jugador = estado_encender(jugador, FLAG_VIVO | FLAG_SUELO);
  imprimirEstados("1. Inicio      ", jugador);

  // 2. Un enemigo lo envenena
  jugador = estado_encender(jugador, FLAG_ENVENENADO);
  imprimirEstados("2. Envenenado  ", jugador);

  // 3. Activa su escudo (Toggle: 0 -> 1)
  jugador = estado_invertir(jugador, FLAG_ESCUDO);
  imprimirEstados("3. Escudo ON   ", jugador);

  // 4. Toma un antídoto (Apagamos solo el veneno)
  jugador = estado_apagar(jugador, FLAG_ENVENENADO);
  imprimirEstados("4. Antidoto    ", jugador);

  // 5. Desactiva su escudo (Toggle: 1 -> 0)
  jugador = estado_invertir(jugador, FLAG_ESCUDO);
  imprimirEstados("5. Escudo OFF  ", jugador);
}

void loop() {
}