import 'dart:io';

void main(List<String> args) {
  print("Ingrese una cantidad en metros: ");
  double metros = double.parse(stdin.readLineSync()!);

  double pulgadas = metros * 39.37;
  double pies = pulgadas / 12;

  print("$metros metros equivalen a $pulgadas pulgadas y $pies pies");
}
