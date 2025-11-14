import 'dart:io';
import 'dart:math';

void main(List<String> args) {

  print("Ingrese el primer valor: ");
  double valor1 = double.parse(stdin.readLineSync()!);

  print("Ingrese el segundo valor: ");
  double valor2 = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor a comparar: ");
  double valor3 = double.parse(stdin.readLineSync()!);

  double areaTriangulo = (valor1 * valor2) / 2;
  double areaCirculo = pi * pow(valor1, 2); // pi * r²
  double areaRectangulo = valor1 * valor2;

  if ((valor3 - areaTriangulo).abs() < 0.0001) { 
    print("Los valores corresponden a un Triangulo.");
  } else if ((valor3 - areaCirculo).abs() < 0.0001) {
    print("Los valores corresponden a un Circulo.");
  } else if ((valor3 - areaRectangulo).abs() < 0.0001) {
    print("Los valores corresponden a un Rectangulo.");
  } else {
    print("No corresponde a ninguna figura conocida.");
  }
}
