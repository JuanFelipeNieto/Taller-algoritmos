import 'dart:io';
import 'dart:math';

void main(List<String> args) {

  print("Ingrese el lado A:");
  double A = double.parse(stdin.readLineSync()!);

  print("Ingrese el lado B:");
  double B = double.parse(stdin.readLineSync()!);

  print("Ingrese el lado C:");
  double C = double.parse(stdin.readLineSync()!);

  List<double> lados = [A, B, C];
  lados.sort(); 

  if (lados[0] + lados[1] > lados[2]) {
    print("\nLos lados forman un triangulo.");

    String tipo;
    if (A == B && B == C) {
      tipo = "Equilatero";
    } else if (A == B || A == C || B == C) {
      tipo = "Isosceles";
    } else {
      tipo = "Escaleno";
    }

    print("Tipo de triangulo: $tipo");

    double S = (A + B + C) / 2;
    double area = sqrt(S * (S - A) * (S - B) * (S - C));

    print("Area del triangulo: $area");
  } else {
    print("\nLos lados no forman un triangulo.");
  }
}
