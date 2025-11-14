import 'dart:io';

void main(List<String> args) {

  print("Ingrese el precio del auto y del terreno: ");
  double precio = double.parse(stdin.readLineSync()!);

  print("Ingrese el porcentaje de devaluacion anual del auto: ");
  double devaluacion = double.parse(stdin.readLineSync()!);

  print("Ingrese el porcentaje de incremento anual del terreno: ");
  double incremento = double.parse(stdin.readLineSync()!);

  double valorAuto = precio * (1 - devaluacion / 100) * (1 - devaluacion / 100) * (1 - devaluacion / 100);

  double valorTerreno = precio * (1 + incremento / 100) * (1 + incremento / 100) * (1 + incremento / 100);

  double devaluacionTotal = precio - valorAuto;
  double incrementoTotal = valorTerreno - precio;

  if (devaluacionTotal <= incrementoTotal / 2) {
    print("\nDebe comprar el auto.");
  } else {
    print("\nNo debe comprar el auto.");
  }

  // Mostrar resultados
  print("Devaluacion total del auto: $devaluacionTotal");
  print("Incremento total del terreno:$incrementoTotal");
}
