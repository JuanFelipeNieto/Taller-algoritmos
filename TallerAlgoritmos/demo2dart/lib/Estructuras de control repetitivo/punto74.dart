import 'dart:io';

void main() {
  print("Ingrese el numero de obreros: ");
  int numObreros = int.parse(stdin.readLineSync()!);

  print("Ingrese el limite de unidades por obrero por semana: ");
  int limiteSemanal = int.parse(stdin.readLineSync()!);

  int obrerosCumplieron = 0;
  String nombreMayor = '';
  int mayorProduccion = 0;
  int totalProduccionEmpresa = 0;

  for (int i = 1; i <= numObreros; i++) {
    print("\nObrero $i");
    print("Ingrese nombre del obrero: ");
    String nombre = stdin.readLineSync()!;

    int totalSemana = 0;

    for (int dia = 1; dia <= 6; dia++) {
      print("Ingrese bloques producidos dia $dia: ");
      int produccionDia = int.parse(stdin.readLineSync()!);
      totalSemana += produccionDia;
    }

    double porcentaje = (totalSemana / limiteSemanal) * 100;
    print("\nResumen del obrero:");
    print("Nombre: $nombre");
    print("Total producido en la semana: $totalSemana");
    print("Porcentaje respecto al límite: ${porcentaje.toStringAsFixed(2)}%");

    if (totalSemana >= limiteSemanal) obrerosCumplieron++;
    if (totalSemana > mayorProduccion) {
      mayorProduccion = totalSemana;
      nombreMayor = nombre;
    }
    totalProduccionEmpresa += totalSemana;
  }

  double porcentajeCumplimiento =
      (obrerosCumplieron / numObreros) * 100;
  double promedioProduccion =
      totalProduccionEmpresa / numObreros;

  print("Porcentaje de obreros que alcanzaron o superaron el limite: ${porcentajeCumplimiento.toStringAsFixed(2)}%");
  print("Obrero que más produjo: $nombreMayor  Bloques: $mayorProduccion");
  print("Promedio de producción de la bloquera en la semana: ${promedioProduccion.toStringAsFixed(2)} bloques");
}
