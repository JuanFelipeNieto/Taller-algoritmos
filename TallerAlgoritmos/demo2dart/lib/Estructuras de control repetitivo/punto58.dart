import 'dart:io';

void main() {

  print("Ingrese el capital a depositar: ");
  double capital = double.parse(stdin.readLineSync()!);

  print("Ingrese la tasa de interés anual: ");
  double tasa = double.parse(stdin.readLineSync()!);

  print("Ingrese la duracion del deposito en semanas: ");
  int semanas = int.parse(stdin.readLineSync()!);

  int dias = semanas * 7;

  for (int i = 1; i <= dias; i++) {
    double interesDia = tasa * capital / 365;
    capital += interesDia;
  }

  print("El capital total acumulado al final de $semanas semanas es: \$${capital.toStringAsFixed(2)}");
}
