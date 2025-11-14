import 'dart:io';

void main() {
  print("Estadisticas de Empresas del Pais");

  stdout.write("Ingrese el numero total de empresas a procesar: ");
  int totalEmpresas = int.parse(stdin.readLineSync()!);

  int empresasAgricolas = 0;
  int empresasMineras = 0;
  int minerasSur = 0;

  Map<int, int> industriasPorLocalizacion = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};

  Map<int, int> sumaTrabajadores = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
  Map<int, int> cantidadEmpresas = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};

  for (int i = 1; i <= totalEmpresas; i++) {
    print("\nEmpresa #$i");

    stdout.write("Actividad (1=Agrícola, 2=Industrial, 3=Minera, 4=Pesquera, 5=Otra): ");
    int actividad = int.parse(stdin.readLineSync()!);

    stdout.write("Localizacion (1=Norte, 2=Sur, 3=Este, 4=Oeste, 5=Otra): ");
    int localizacion = int.parse(stdin.readLineSync()!);

    stdout.write("Numero de trabajadores: ");
    int trabajadores = int.parse(stdin.readLineSync()!);

    cantidadEmpresas[actividad] = (cantidadEmpresas[actividad] ?? 0) + 1;
    sumaTrabajadores[actividad] = (sumaTrabajadores[actividad] ?? 0) + trabajadores;

    if (actividad == 1) empresasAgricolas++;

    if (actividad == 3) {
      empresasMineras++;
      if (localizacion == 2) minerasSur++;
    }

    if (actividad == 2) {
      industriasPorLocalizacion[localizacion] =
          (industriasPorLocalizacion[localizacion] ?? 0) + 1;
    }
  }


  double porcentajeAgricolas = (empresasAgricolas / totalEmpresas) * 100;
  print("Porcentaje de empresas agrícolas del país: ${porcentajeAgricolas.toStringAsFixed(2)}%");

  if (empresasMineras > 0) {
    double porcentajeMinerasSur = (minerasSur / empresasMineras) * 100;
    print("Porcentaje de empresas mineras ubicadas en el sur: ${porcentajeMinerasSur.toStringAsFixed(2)}%");
  } else {
    print("No hay empresas mineras registradas.");
  }

  print("\nPromedio de trabajadores por actividad:");
  Map<int, String> nombreActividad = {
    1: "Agricola",
    2: "Industrial",
    3: "Minera",
    4: "Pesquera",
    5: "Otra"
  };

  for (int tipo in nombreActividad.keys) {
    if (cantidadEmpresas[tipo]! > 0) {
      double promedio = sumaTrabajadores[tipo]! / cantidadEmpresas[tipo]!;
      print(" ${nombreActividad[tipo]}: ${promedio.toStringAsFixed(2)} trabajadores");
    } else {
      print(" ${nombreActividad[tipo]}: No hay empresas registradas");
    }
  }

  if (cantidadEmpresas[2]! > 0) {
    int maxLocal = industriasPorLocalizacion.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    Map<int, String> nombreLocal = {
      1: "Norte",
      2: "Sur",
      3: "Este",
      4: "Oeste",
      5: "Otra"
    };

    print("\nLocalizacion con mayor numero de empresas industriales: ${nombreLocal[maxLocal]}");
  } else {
    print("\nNo hay empresas industriales registradas.");
  }
}
