import 'dart:io';

void main(List<String> args) {

  print("Ingrese la cantidad de galones surtidos:");
  double galones = double.parse(stdin.readLineSync()!);

  double litros = galones * 3.785;

  double precioLitro = 100;
  double totalPagar = litros * precioLitro;

  print("\nCantidad en litros: $litros");
  print("Monto total a pagar: $totalPagar Bolivares.");
}
