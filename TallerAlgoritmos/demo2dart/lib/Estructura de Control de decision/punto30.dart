import 'dart:io';

void main(List<String> args) {

  print("Ingrese el valor de A: ");
  int A = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de B: ");
  int B = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de C: ");
  int C = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de D: ");
  int D = int.parse(stdin.readLineSync()!);

  int N = A * 1000 + B * 100 + C * 10 + D;

  int centenas = (N / 100).round(); 
  int redondeado = centenas * 100; 

  print("Numero original: $N");
  print("Número redondeado a la centena mas proxima: $redondeado");
}
