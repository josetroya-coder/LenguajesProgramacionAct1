#include <stdio.h>

int main() {
    char sucursales[25][50];
    float ventas[25];
    float suma = 0;
    float promedio;

    for (int i = 0; i < 25; i++) {
        printf("Ingrese el nombre de la sucursal %d: ", i + 1);
        scanf("%s", sucursales[i]);

        printf("Ingrese las ventas: ");
        scanf("%f", &ventas[i]);

        suma = suma + ventas[i];
    }

    promedio = suma / 25;

    printf("\nPromedio de ventas: %.2f\n", promedio);

    printf("\nSucursales por encima del promedio:\n");

    for (int i = 0; i < 25; i++) {
        if (ventas[i] > promedio) {
            printf("%s - %.2f\n", sucursales[i], ventas[i]);
        }
    }

    return 0;
}