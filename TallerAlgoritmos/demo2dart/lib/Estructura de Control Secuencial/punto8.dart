import 'dart:io';
import 'dart:math';

void main(List<String> args) {
  print("Ingrese la longitud del primer lado: ");
  double lado1 = double.parse(stdin.readLineSync()!);

  print("Ingrese la longitud del segundo lado: ");
  double lado2 = double.parse(stdin.readLineSync()!);

  print("Ingrese la longitud del tercer lado: ");
  double lado3 = double.parse(stdin.readLineSync()!);

  double semiperimetro = (lado1 + lado2 + lado3) / 2;
  double area = sqrt(semiperimetro * (semiperimetro - lado1) * (semiperimetro - lado2) * (semiperimetro - lado3));

  print("El área del triángulo es de: $area");
}
