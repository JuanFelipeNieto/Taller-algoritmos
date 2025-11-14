import 'dart:io';

void main(List<String> args) {

  print("Ingrese el precio al contado:");
  double p = double.parse(stdin.readLineSync()!);

  print("Ingrese el valor de cada una de las 12 cuotas:");
  double t = double.parse(stdin.readLineSync()!);

  double totalCredito = t * 12;

  double recargo = totalCredito - p;

  double porcentajeRecargo = (recargo / p) * 100;

  print("El porcentaje de recargo por pagar en cuotas es de: $porcentajeRecargo%.");
}
