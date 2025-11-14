import 'dart:io';

void main(List<String> args) {

  print("Nombre del trabajador:");
  String nombre = stdin.readLineSync()!;

  print("Horas normales trabajadas:");
  int horasNormales = int.parse(stdin.readLineSync()!);

  print("Pago por hora normal:");
  double pagoHora = double.parse(stdin.readLineSync()!);

  print("Horas extras trabajadas:");
  int horasExtras = int.parse(stdin.readLineSync()!);

  print("Numero de hijos:");
  int hijos = int.parse(stdin.readLineSync()!);

  
  double sueldoBase = horasNormales * pagoHora;

  
  double pagoExtras = horasExtras * (pagoHora * 1.25);

  // Cálculo de deducciones
  double deduccionParo = sueldoBase * 0.05;
  double deduccionVivienda = sueldoBase * 0.02;
  double deduccionCaja = sueldoBase * 0.07;
  double totalDeducciones = deduccionParo + deduccionVivienda + deduccionCaja;

  // Cálculo de asignaciones
  double actAcademica = 25000;
  double porHijo = hijos * 17300;
  double primaHogar = 18000;
  double totalAsignaciones = actAcademica + porHijo + primaHogar;

  // Cálculo del sueldo neto
  double sueldoNeto = (sueldoBase + pagoExtras + totalAsignaciones) - totalDeducciones;

  print("Pago de: $nombre");
  print("Asignaciones totales: $totalAsignaciones");
  print("Deducciones totales: $totalDeducciones");
  print("Sueldo neto: $sueldoNeto");
}
