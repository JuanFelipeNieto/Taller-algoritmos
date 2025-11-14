import 'dart:io';
import 'dart:math';

void main() {

  print("Ingrese un numero positivo: ");
  double N = double.parse(stdin.readLineSync()!);

  if (N <= 0) {
    print("Error: el numero debe ser positivo.");
    return;
  }

  double X = 0.1;
  double RN;

  do {
    RN = (X + N / X) / 2;
    if ((X - RN).abs() < 0.000001) break; 
    X = RN; 
  } while (true);

  print("La raiz cuadrada aproximada de $N es: ${RN.toStringAsFixed(6)}");
}
