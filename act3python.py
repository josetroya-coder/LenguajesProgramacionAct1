sucursales = []
ventas = []

suma = 0

for i in range(2):
    sucursal = input("Ingrese el nombre de la sucursal: ")
    venta = float(input("Ingrese las ventas: "))

    sucursales.append(sucursal)
    ventas.append(venta)

    suma = suma + venta

promedio = suma / 2

print("\nPromedio de ventas:", promedio)

print("\nSucursales por encima del promedio:")

for i in range(2):
    if ventas[i] > promedio:
        print(sucursales[i], "-", ventas[i])