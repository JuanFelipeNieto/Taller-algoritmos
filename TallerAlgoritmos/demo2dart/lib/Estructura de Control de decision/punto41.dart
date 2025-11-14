import 'dart:io';

void main(List<String> args) {

  print("Ingrese la superficie del bosque en hectareas: ");
  double hectareas = double.parse(stdin.readLineSync()!);

  double superficie = hectareas * 10000;

  double porcPino, porcOyamel, porcCedro;

  if (superficie > 1000000) {
    porcPino = 0.70;
    porcOyamel = 0.20;
    porcCedro = 0.10;
  } else {
    porcPino = 0.50;
    porcOyamel = 0.30;
    porcCedro = 0.20;
  }

  double supPino = superficie * porcPino;
  double supOyamel = superficie * porcOyamel;
  double supCedro = superficie * porcCedro;

  double numPinos = (supPino / 10) * 8;
  double numOyameles = (supOyamel / 15) * 15;
  double numCedros = (supCedro / 18) * 10;

  print("Superficie total: $superficie m²");
  print("Pinos a sembrar: $numPinos");
  print("Oyameles a sembrar: $numOyameles");
  print("Cedros a sembrar: $numCedros");
}
