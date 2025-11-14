import 'dart:io';

void main(List<String> args) {
  print("Ingrese el capital actual de la empresa: ");
  double capital = double.parse(stdin.readLineSync()!);

  double nuevoSaldo;
  double prestamo = 0;

  if (capital < 0) {
    nuevoSaldo = 10000;
    prestamo = 10000 - capital;
  } else if (capital <= 20000) {
    nuevoSaldo = 20000;
    prestamo = 20000 - capital;
  } else {
    nuevoSaldo = capital;
    prestamo = 0;
  }

  double equipo = 5000;
  double mobiliario = 2000;

  double resto = nuevoSaldo - (equipo + mobiliario);

  double insumos = resto / 2;
  double incentivos = resto / 2;

  print("Capital inicial: $capital");
  print("Nuevo saldo disponible: $nuevoSaldo");

  if (prestamo > 0) {
    print("Monto a pedir al banco: $prestamo");
  } else {
    print("No se necesita pedir prestamo.");
  }

  print("\nDistribucion del presupuesto:");
  print("Equipo de cómputo: $equipo");
  print("Mobiliario: $mobiliario");
  print("Compra de insumos: $insumos");
  print("Incentivos al personal: $incentivos");
}
