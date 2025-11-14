import 'dart:io';

void main(List<String> args) {

  print("Ingrese la distancia recorrida en kilometros: ");
  double km = double.parse(stdin.readLineSync()!);

  double total = 0;

  if (km <= 300) {
    total = 5000; 
  } else if (km <= 1000) {
    total = 5000 + (km - 300) * 200; 
  } else {
    total = 5000 + (700 * 200) + ((km - 1000) * 150); 
  }

  print("Total a pagar: $total");
}
