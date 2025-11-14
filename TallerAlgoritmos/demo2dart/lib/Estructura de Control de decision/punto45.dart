import 'dart:io';
import 'dart:math';

void main(List<String> args) {
  print("Ingrese el valor de A: ");
  double A = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de B: ");
  double B = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de C: ");
  double C = double.parse(stdin.readLineSync()!);

  double D = pow(B, 2) - 4 * A * C;

  print("\nEl discriminante (D) es: ${D.toStringAsFixed(2)}");

  if (D == 0) {
    double X = -B / (2 * A);
    print("Las raices son reales e iguales:");
    print("X1 = X2 = ${X.toStringAsFixed(2)}");
  } else if (D > 0) {
    double X1 = (-B + sqrt(D)) / (2 * A);
    double X2 = (-B - sqrt(D)) / (2 * A);
    print("Las raices son reales y diferentes:");
    print("X1 = ${X1.toStringAsFixed(2)}");
    print("X2 = ${X2.toStringAsFixed(2)}");
  } else {
    print("No tiene solución en los numeros reales.");
  }
}
