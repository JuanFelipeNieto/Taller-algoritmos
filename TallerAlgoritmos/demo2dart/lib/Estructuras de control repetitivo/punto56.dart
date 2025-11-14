import 'dart:io';

void main() {
  // Solicitar los dos números enteros
  print("Ingrese el dividendo: ");
  int dividendo = int.parse(stdin.readLineSync()!);

  print("Ingrese el divisor: ");
  int divisor = int.parse(stdin.readLineSync()!);

  int cociente = 0;
  int resto = dividendo;

  if (divisor == 0) {
    print("Error: no se puede dividir entre cero.");
    return;
  }

  while (resto >= divisor) {
    resto -= divisor; 
    cociente++;      
  }

  print("Cociente: $cociente");
  print("Resto: $resto");
}
