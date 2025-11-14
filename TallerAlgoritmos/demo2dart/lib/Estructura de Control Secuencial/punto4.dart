import 'dart:collection';
import 'package:demo2dart/operaciones.dart' as demo2dart;
import 'dart:io';

void main(List<String> args) {
  print("Ingrese el valor del producto: ");
  double valor_Producto = double.parse(stdin.readLineSync()!);

  double descuento = valor_Producto * 0.15;
  double total = valor_Producto - descuento;

  print("Usted debe pagar un total de: $total");
}
