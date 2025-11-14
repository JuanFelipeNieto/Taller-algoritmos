import 'dart:io';

void main(List<String> args) {
  // Entrada de datos
  print("Ingrese la temperatura en grados Fahrenheit: ");
  double temp = double.parse(stdin.readLineSync()!);

  String deporte = "";

  if (temp > 85) {
    deporte = "Natacion";
  } else if (temp > 70 && temp <= 85) {
    deporte = "Tenis";
  } else if (temp > 32 && temp <= 70) {
    deporte = "Golf";
  } else if (temp > 10 && temp <= 32) {
    deporte = "Esqui";
  } else {
    deporte = "Marcha";
  }

  print("Temperatura ingresada: $temp °F");
  print("Deporte apropiado: $deporte");
}
