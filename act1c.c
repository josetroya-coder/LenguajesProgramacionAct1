#include <stdio.h>

int main() {
    float valor, suma = 0, promedio;

    for (int i = 0; i < 10; i++) {
        printf("Ingrese un valor: ");
        scanf("%f", &valor);

        suma = suma + valor;
    }

    promedio = suma / 10;

    printf("La suma es: %.2f\n", suma);
    printf("El promedio es: %.2f\n", promedio);

    return 0;
}