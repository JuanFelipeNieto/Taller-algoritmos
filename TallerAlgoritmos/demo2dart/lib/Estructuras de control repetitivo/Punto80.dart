import 'dart:io';

void main() {
  print("Ingrese la cantidad de registros de personas:");
  int totalPersonas = int.parse(stdin.readLineSync()!);

  Map<String, int> desempleadosSinEducMayor25PorMunicipio = {};
  Map<String, int> totalPersonasPorCiudad = {};
  Map<String, int> desempleadosSinEducMayor25PorCiudad = {};
  Map<String, int> profesionalesDesempleadosPorEstado = {};
  Map<String, int> totalPorEstado = {};

  for (int i = 1; i <= totalPersonas; i++) {
    print("\nRegistro $i:");
    stdout.write("Codigo del Estado (2 digitos): ");
    String estado = stdin.readLineSync()!;

    stdout.write("Codigo de la Ciudad (4 digitos): ");
    String ciudad = stdin.readLineSync()!;

    stdout.write("Codigo del Municipio (6 digitos): ");
    String municipio = stdin.readLineSync()!;

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Nivel de educacion (N, B, S, P): ");
    String nivel = stdin.readLineSync()!.toUpperCase();

    stdout.write("Situacion actual (D=Desempleado, E=Empleado): ");
    String situacion = stdin.readLineSync()!.toUpperCase();

    totalPersonasPorCiudad.update(ciudad, (v) => v + 1, ifAbsent: () => 1);
    totalPorEstado.update(estado, (v) => v + 1, ifAbsent: () => 1);

    if (situacion == "D" && nivel == "N" && edad > 25) {
      desempleadosSinEducMayor25PorMunicipio.update(municipio, (v) => v + 1, ifAbsent: () => 1);
      desempleadosSinEducMayor25PorCiudad.update(ciudad, (v) => v + 1, ifAbsent: () => 1);
    }

    if (situacion == "D" && nivel == "P") {
      profesionalesDesempleadosPorEstado.update(estado, (v) => v + 1, ifAbsent: () => 1);
    }
  }

  print("\n=== Resultados por Municipio ===");
  desempleadosSinEducMayor25PorMunicipio.forEach((municipio, cantidad) {
    print("Municipio $municipio -> Desempleados sin educacion y mayores de 25: $cantidad");
  });

  print("\n=== Ciudades con mas del 50% de personas desempleadas sin educacion y mayores de 25 ===");
  desempleadosSinEducMayor25PorCiudad.forEach((ciudad, cantidad) {
    int total = totalPersonasPorCiudad[ciudad] ?? 0;
    double porcentaje = total > 0 ? (cantidad / total) * 100 : 0;
    if (porcentaje > 50) {
      print("Ciudad $ciudad -> ${porcentaje.toStringAsFixed(2)}%");
    }
  });

  print("\n=== Estado con mayor porcentaje de profesionales desempleados ===");
  String? estadoMax;
  double maxPorcentaje = 0;

  profesionalesDesempleadosPorEstado.forEach((estado, cantidad) {
    int total = totalPorEstado[estado] ?? 1;
    double porcentaje = (cantidad / total) * 100;
    if (porcentaje > maxPorcentaje) {
      maxPorcentaje = porcentaje;
      estadoMax = estado;
    }
  });

  if (estadoMax != null) {
    print("Estado $estadoMax con ${maxPorcentaje.toStringAsFixed(2)}% de profesionales desempleados.");
  } else {
    print("No hay profesionales desempleados registrados.");
  }
}
