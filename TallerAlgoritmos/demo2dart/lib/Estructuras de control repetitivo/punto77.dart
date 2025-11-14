import 'dart:io';

void main() {
  const int numEstados = 5;
  List<String> nombresEstados = [];
  List<int> poblacionesEstados = [];

  print("Ingrese el total de habitantes del pais:");
  int totalPais = int.parse(stdin.readLineSync()!);

  // Captura de datos de los 5 estados
  for (int i = 1; i <= numEstados; i++) {
    print("\nEstado $i");
    print("Ingrese el nombre del estado:");
    String nombreEstado = stdin.readLineSync()!;
    nombresEstados.add(nombreEstado);

    print("Ingrese la cantidad de municipios del estado $nombreEstado:");
    int municipios = int.parse(stdin.readLineSync()!);

    int sumaHabitantes = 0;

    for (int j = 1; j <= municipios; j++) {
      print("Ingrese habitantes del municipio $j:");
      int habitantes = int.parse(stdin.readLineSync()!);
      sumaHabitantes += habitantes;
    }

    poblacionesEstados.add(sumaHabitantes);
  }

  int maxPoblacion = poblacionesEstados.reduce((a, b) => a > b ? a : b);
  int indexMax = poblacionesEstados.indexOf(maxPoblacion);
  String estadoMayor = nombresEstados[indexMax];

  int minPoblacion = poblacionesEstados.reduce((a, b) => a < b ? a : b);
  int indexMin = poblacionesEstados.indexOf(minPoblacion);
  String estadoMenor = nombresEstados[indexMin];

  int totalEstados = poblacionesEstados.reduce((a, b) => a + b);
  double porcentaje = (totalEstados / totalPais) * 100;

  double promedio = totalEstados / numEstados;

  print("Estado con mayor poblacion: $estadoMayor ($maxPoblacion habitantes)");
  print("Estado con menor poblacion: $estadoMenor ($minPoblacion habitantes)");
  print("Porcentaje respecto al total del pais: ${porcentaje.toStringAsFixed(2)}%");
  print("Promedio de habitantes por estado: ${promedio.toStringAsFixed(2)}");
}
