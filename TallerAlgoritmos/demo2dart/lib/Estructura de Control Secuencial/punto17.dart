import 'dart:io';

void main(List<String> args) {

  print("Ingrese el precio de venta al público:");
  double pvp = double.parse(stdin.readLineSync()!);

  print("Ingrese el precio final pagado:");
  double precioFinal = double.parse(stdin.readLineSync()!);

  double descuento = ((pvp - precioFinal) / pvp) * 100;

  print("\nEl descuento aplicado es de: $descuento%.");
}
