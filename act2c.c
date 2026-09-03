#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main() {
    int numero;
    int pares = 0;
    int impares = 0;

    srand(time(NULL));

    for (int i = 0; i < 500; i++) {
        numero = 50 + rand() % 51;

        if (numero % 2 == 0) {
            pares = pares + 1;
        } else {
            impares = impares + 1;
        }
    }

    printf("Cantidad de pares: %d\n", pares);
    printf("Cantidad de impares: %d\n", impares);

    return 0;
}