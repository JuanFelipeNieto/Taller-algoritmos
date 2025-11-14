import 'dart:io';

void main(List<String> args) {
  // Captura de coeficientes
  print("Ingrese el valor de a:");
  double a = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de b:");
  double b = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de c:");
  double c = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de d:");
  double d = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de e:");
  double e = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de f:");
  double f = double.parse(stdin.readLineSync()!);

  double determinante = (a * e) - (b * d);

  double x = ((c * e) - (b * f)) / determinante;
  double y = ((a * f) - (c * d)) / determinante;

  print("\nEl valor de X es: $x");
  print("El valor de Y es: $y");
}
