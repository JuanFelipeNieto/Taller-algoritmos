import 'dart:io';
import 'dart:math';

void main(List<String> args) {

  print("Ingrese el valor de A:");
  int A = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de B:");
  int B = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de C:");
  int C = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de D:");
  int D = int.parse(stdin.readLineSync()!);

  double resultado;


  if (D == 0) {
    resultado = pow(A * C, 2).toDouble();
  } else if (D > 0) {
    resultado = pow(A * B, 3) / D;
  } else {
    resultado = 0; 
  }

  print("El resultado es: $resultado");
}
