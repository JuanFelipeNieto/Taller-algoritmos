import 'dart:io';

void main(List<String> args) {
  print("Ingrese la cantidad en bolivares: ");
  int cantidad = int.parse(stdin.readLineSync()!);

  List<int> denominaciones = [50000, 20000, 10000, 5000, 2000, 1000, 500, 100, 50, 20, 10];


  for (int valor in denominaciones) {
    int cantidadBilletes = cantidad ~/ valor; // División entera
    cantidad = cantidad % valor; // Resto de la cantidad
    if (cantidadBilletes > 0) {
      print(" $valor : $cantidadBilletes billetes");
    }
  }

  if (cantidad > 0) {
    print("Cantidad sobrante: $cantidad");
  }
}
