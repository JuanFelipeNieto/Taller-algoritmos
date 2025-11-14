import 'dart:io';

void main(List<String> args) {
  // Captura de datos
  print("Ingrese el capital prestado:");
  double capital = double.parse(stdin.readLineSync()!);

  print("Ingrese los intereses pagados:");
  double interes = double.parse(stdin.readLineSync()!);

  double tiempo = 4;

  double tasa = (interes * 100) / (capital * tiempo);

  print("El porcentaje anual cobrado por el prestamo es de: $tasa%.");
}
