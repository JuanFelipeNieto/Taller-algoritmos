import 'dart:io';

void main() {

  stdout.write("Ingrese la cantidad de empleados: ");
  int m = int.parse(stdin.readLineSync()!);

  // Variables acumuladoras
  double totalGeneralSueldos = 0;
  int totalEdad = 0;

  // Totales por nacionalidad y tipo
  int totalV1 = 0, totalV2 = 0, totalV3 = 0;
  int totalExtranjerosImpar = 0;

  for (int i = 1; i <= m; i++) {
    print("\nEmpleado #$i");

    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Nacionalidad (V o E): ");
    String nacionalidad = stdin.readLineSync()!.toUpperCase();

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Tipo de empleado (1, 2 o 3): ");
    int tipo = int.parse(stdin.readLineSync()!);

    stdout.write("Horas trabajadas: ");
    int horas = int.parse(stdin.readLineSync()!);

    // Determinar pago por hora
    double pagoHora = 0;
    if (tipo == 1) {
      pagoHora = 5000;
    } else if (tipo == 2) {
      pagoHora = 10000;
    } else if (tipo == 3) {
      pagoHora = 15000;
    } else {
      print("Tipo invalido, se omite empleado.");
      continue;
    }

    double sueldoBasico = pagoHora * horas;

    double seguro = sueldoBasico > 100000 ? sueldoBasico * 0.03 : 0;

    double sueldoNeto = sueldoBasico - seguro;

    totalGeneralSueldos += sueldoNeto;
    totalEdad += edad;

    if (nacionalidad == 'V') {
      if (tipo == 1) totalV1++;
      if (tipo == 2) totalV2++;
      if (tipo == 3) totalV3++;
    }

    if (nacionalidad == 'E' && edad % 2 != 0) {
      totalExtranjerosImpar++;
    }

    print("\nDetalle del empleado:");
    print("Nombre: $nombre");
    print("Sueldo basico: ${sueldoBasico.toStringAsFixed(2)} Bs.");
    print("Seguro social: ${seguro.toStringAsFixed(2)} Bs.");
    print("Sueldo neto: ${sueldoNeto.toStringAsFixed(2)} Bs.");
  }

  double promedioEdad = m > 0 ? totalEdad / m : 0;

  print("Total de venezolanos tipo 1: $totalV1");
  print("Total de venezolanos tipo 2: $totalV2");
  print("Total de venezolanos tipo 3: $totalV3");
  print("Total de extranjeros con edad impar: $totalExtranjerosImpar");
  print("Promedio de edad de todos los empleados: ${promedioEdad.toStringAsFixed(2)} años");
  print("Total general a pagar en sueldos: ${totalGeneralSueldos.toStringAsFixed(2)} Bs.");
}
