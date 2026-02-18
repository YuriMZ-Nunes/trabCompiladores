#include <stdio.h>
#include <stdbool.h>

float potencia(float b, float e);

int main() {
  float base;
  float exp;
  float resultado;
  base = 2.0;
  exp = 10.0;
  resultado = potencia(base, exp);
  printf("%f\n", (float)resultado);
  return 0;
}

float potencia(float b, float e) {
  float res;
  float cont;
  res = 1.0;
  cont = 0.0;
  while ((cont < e)) {
    res = (res * b);
    cont = (cont + 1.0);
  }
  return res;
}
