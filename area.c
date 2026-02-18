#include <stdio.h>
#include <stdbool.h>


int main() {
  float raio;
  float area;
  bool eGrande;
  scanf("%f", &raio);
  area = (3.14 * (raio * raio));
  printf("%f\n", (float)area);
  if ((area > 100.0)) {
    eGrande = true;
    printf("%f\n", (float)eGrande);
  }
  return 0;
}
