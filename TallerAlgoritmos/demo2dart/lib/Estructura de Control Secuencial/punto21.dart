import 'dart:io';

void main(List<String> args) {

  print("Ingrese la cantidad de naranjas:");
  int x = int.parse(stdin.readLineSync()!);

  print("Ingrese el precio por docena:");
  double y = double.parse(stdin.readLineSync()!);

  print("Ingrese el monto obtenido por la venta total:");
  double k = double.parse(stdin.readLineSync()!);

  double costoCompra = (x / 12) * y;

  double ganancia = k - costoCompra;

  double porcentajeGanancia = (ganancia / costoCompra) * 100;

  print("El porcentaje de ganancia es de: $porcentajeGanancia%.");
}
