import 'dart:io';

void main(List<String> args) {
  print("Ingrese la lectura anterior del medidor:");
  double lecturaAnterior = double.parse(stdin.readLineSync()!);

  print("Ingrese la lectura actual del medidor:");
  double lecturaActual = double.parse(stdin.readLineSync()!);

  print("Ingrese el costo por kilovatio:");
  double costoKwh = double.parse(stdin.readLineSync()!);

  double consumo = lecturaActual - lecturaAnterior;

  double totalPagar = consumo * costoKwh;

  print("\nEl consumo del mes es de: $consumo kWh");
  print("El monto total a pagar es: $totalPagar pesos.");
}
