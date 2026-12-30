#include <Arduino.h>

extern "C" int entrenar_perceptron(int x1, int x2, int y_esperado, int lr, int* pesos);
extern "C" int predecir_perceptron(int x1, int x2, int* pesos);

int aPuntoFijo(float v) { return (int)(v * 256.0f); }
float aFloat(int fp)    { return fp / 256.0f; }

void setup() {
  Serial.begin(115200);
  delay(1000);

  // La neurona nace SIN saber nada: w1 = 0, w2 = 0, bias = 0
  int pesos[3] = { 0, 0, 0 };
  int lr = aPuntoFijo(0.25f); // Tasa de aprendizaje = 0.25

  // Datos de entrenamiento: Compuerta AND
  // Formato: { x1, x2, salida_esperada }
  int datos[4][3] = {
    { 0, 0, 0 },
    { 0, 1, 0 },
    { 1, 0, 0 },
    { 1, 1, 1 }
  };

  Serial.println("=== ENTRENANDO PERCEPTRON DESDE CERO (COMPUERTA AND) ===");

  for (int epoca = 1; epoca <= 20; epoca++) {
    int errores_epoca = 0;

    for (int i = 0; i < 4; i++) {
      int x1 = aPuntoFijo(datos[i][0]);
      int x2 = aPuntoFijo(datos[i][1]);
      int y  = datos[i][2];

      int err = entrenar_perceptron(x1, x2, y, lr, pesos);
      if (err != 0) errores_epoca++;
    }

    Serial.print("Epoca ");
    Serial.print(epoca);
    Serial.print(" | Errores: ");
    Serial.print(errores_epoca);
    Serial.print(" | w1=");
    Serial.print(aFloat(pesos[0]), 2);
    Serial.print(" w2=");
    Serial.print(aFloat(pesos[1]), 2);
    Serial.print(" bias=");
    Serial.println(aFloat(pesos[2]), 2);

    if (errores_epoca == 0) {
      Serial.println(">> ¡CONVERGENCIA ALCANZADA! La neurona ya aprendio.");
      break;
    }
  }

  // Verificación final con los pesos que descubrió sola
  Serial.println("\n=== PRUEBA FINAL ===");
  for (int i = 0; i < 4; i++) {
    int pred = predecir_perceptron(aPuntoFijo(datos[i][0]), aPuntoFijo(datos[i][1]), pesos);
    Serial.print(datos[i][0]);
    Serial.print(" AND ");
    Serial.print(datos[i][1]);
    Serial.print(" = ");
    Serial.println(pred);
  }
}

void loop() {
}