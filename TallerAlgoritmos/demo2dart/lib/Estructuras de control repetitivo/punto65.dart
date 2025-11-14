import 'dart:io';

void main() {

  stdout.write("Nombre del trabajador: ");
  String nombre = stdin.readLineSync()!;

  stdout.write("Cedula: ");
  String cedula = stdin.readLineSync()!;

  stdout.write("Tipo de trabajador (O=Obrero, A=Administrativo, E=Ejecutivo): ");
  String tipo = stdin.readLineSync()!.toUpperCase();

  double sueldoBasico = 0;
  if (tipo == "O") {
    sueldoBasico = 100000;
  } else if (tipo == "A") {
    sueldoBasico = 165500;
  } else if (tipo == "E") {
    sueldoBasico = 250000;
  } else {
    print("Tipo de trabajador no valido. Se asignara sueldo 0.");
  }

  stdout.write("Numero de hijos (maximo 5): ");
  int numHijos = int.parse(stdin.readLineSync()!);
  if (numHijos > 5) numHijos = 5;

  stdout.write("Porcentaje de asistencia: ");
  double asistencia = double.parse(stdin.readLineSync()!);

  double aporteHijos = sueldoBasico * 0.10 * numHijos; 
  double aporteAsistencia = (asistencia > 95) ? sueldoBasico * 0.05 : 0;

  double deduccionCaja = sueldoBasico * 0.10;
  double deduccionSeguro = sueldoBasico * 0.02;

  double sueldoNeto =
      sueldoBasico + aporteHijos + aporteAsistencia - deduccionCaja - deduccionSeguro;

  print("\nRegistro del Trabajador");
  print("Nombre: $nombre");
  print("Cédula: $cedula");
  print("Sueldo basico: \$${sueldoBasico.toStringAsFixed(2)}");
  print("Aporte por hijos: \$${aporteHijos.toStringAsFixed(2)}");
  print("Aporte por asistencia: \$${aporteAsistencia.toStringAsFixed(2)}");
  print("Deducción Caja de Ahorros: \$${deduccionCaja.toStringAsFixed(2)}");
  print("Deducción Seguro Social: \$${deduccionSeguro.toStringAsFixed(2)}");
  print("Sueldo neto: \$${sueldoNeto.toStringAsFixed(2)}");
}
