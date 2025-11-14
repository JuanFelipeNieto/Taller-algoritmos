import 'dart:io';

void main(List<String> args) {

  print("Ingrese la lectura anterior del medidor ");
  double lecturaAnterior = double.parse(stdin.readLineSync()!);

  print("Ingrese la lectura actual del medidor ");
  double lecturaActual = double.parse(stdin.readLineSync()!);

  double consumo = lecturaActual - lecturaAnterior;

  double costoPorKwh;
  if (consumo <= 100) {
    costoPorKwh = 2622.00;
  } else if (consumo <= 300) {
    costoPorKwh = 79.78;
  } else if (consumo <= 500) {
    costoPorKwh = 89.52;
  } else {
    costoPorKwh = 97.95;
  }

  double montoPagar = consumo * costoPorKwh;

  print("\nConsumo total: $consumo kWh");
  print("Costo por kWh aplicado: $costoPorKwh");
  print("Monto total a pagar: $montoPagar");
}
