import 'dart:io';

void main(List<String> args) {
  // Captura de datos
  print("Ingrese los kilogramos de harina obtenidos:");
  int m = int.parse(stdin.readLineSync()!);

  print("Ingrese los litros de aceite obtenidos:");
  int n = int.parse(stdin.readLineSync()!);

  print("Ingrese el precio por bulto de harina:");
  double b1 = double.parse(stdin.readLineSync()!);

  print("Ingrese el precio por caja de aceite:");
  double b2 = double.parse(stdin.readLineSync()!);

  print("Ingrese el precio al detal por kg de harina:");
  double b3 = double.parse(stdin.readLineSync()!);

  print("Ingrese el precio al detal por litro de aceite:");
  double b4 = double.parse(stdin.readLineSync()!);

  int bultosHarina = m ~/ 24;
  int harinaSobrante = m % 24;

  int cajasAceite = n ~/ 15;
  int aceiteSobrante = n % 15;

  // Cálculo del ingreso total
  double ingreso = (bultosHarina * b1) + (harinaSobrante * b3) + (cajasAceite * b2) + (aceiteSobrante * b4);

  print("\nEl ingreso total por tonelada de maiz es de: $ingreso .");
}
