import 'dart:io';

void main() {
  print("Encuesta de Alumnos");

  stdout.write("Ingrese el numero total de alumnos encuestados: ");
  int totalAlumnos = int.parse(stdin.readLineSync()!);

  int totalHombres = 0, totalMujeres = 0;
  int sumaEdadHombres = 0, sumaEdadMujeres = 0;

  Map<int, int> estadoCivilContador = {1: 0, 2: 0, 3: 0, 4: 0};

  
  Map<String, int> especialidadContador = {};

  int mujeresAdultas = 0;
  int hombresJovenes = 0;
  int mujeresSolteras = 0;
  int hombresSolteros = 0;

  for (int i = 1; i <= totalAlumnos; i++) {
    print("\nAlumno #$i");

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Sexo (M o F): ");
    String sexo = stdin.readLineSync()!.toUpperCase();

    stdout.write("Estado civil (1=Soltero, 2=Casado, 3=Divorciado, 4=Viudo): ");
    int estadoCivil = int.parse(stdin.readLineSync()!);

    stdout.write("Especialidad: ");
    String especialidad = stdin.readLineSync()!;

    if (sexo == "M") {
      totalHombres++;
      sumaEdadHombres += edad;
      if (edad > 17 && edad < 21) hombresJovenes++;
      if (estadoCivil == 1) hombresSolteros++;
    } else if (sexo == "F") {
      totalMujeres++;
      sumaEdadMujeres += edad;
      if (edad > 21) mujeresAdultas++;
      if (estadoCivil == 1) mujeresSolteras++;
    }

    estadoCivilContador[estadoCivil] = (estadoCivilContador[estadoCivil] ?? 0) + 1;

    especialidadContador[especialidad] = (especialidadContador[especialidad] ?? 0) + 1;
  }


  double promedioMujeres =
      totalMujeres > 0 ? sumaEdadMujeres / totalMujeres : 0;
  print(" Promedio de edad de las mujeres: ${promedioMujeres.toStringAsFixed(2)}");

  double promedioHombres =
      totalHombres > 0 ? sumaEdadHombres / totalHombres : 0;
  print(" Promedio de edad de los hombres: ${promedioHombres.toStringAsFixed(2)}");

  print("Cantidad de hombres: $totalHombres");
  print("   Cantidad de mujeres: $totalMujeres");

  print("\n Porcentaje por estado civil:");
  Map<int, String> nombreEstado = {
    1: "Soltero",
    2: "Casado",
    3: "Divorciado",
    4: "Viudo"
  };
  for (var estado in nombreEstado.keys) {
    double porcentaje =
        (estadoCivilContador[estado]! / totalAlumnos) * 100;
    print("   ${nombreEstado[estado]}: ${porcentaje.toStringAsFixed(2)}%");
  }

  print("\nCantidad de alumnos por especialidad:");
  especialidadContador.forEach((esp, cant) {
    double porcentaje = (cant / totalAlumnos) * 100;
    print(" $esp: $cant alumnos (${porcentaje.toStringAsFixed(2)}%)");
  });

  double porcentajeMujeresAdultas =
      totalMujeres > 0 ? (mujeresAdultas / totalMujeres) * 100 : 0;
  print("\nPorcentaje de mujeres adultas: ${porcentajeMujeresAdultas.toStringAsFixed(2)}%");

  double porcentajeHombresJovenes =
      totalHombres > 0 ? (hombresJovenes / totalHombres) * 100 : 0;
  print("Porcentaje de hombres jovenes: ${porcentajeHombresJovenes.toStringAsFixed(2)}%");

  print("Hombres solteros: $hombresSolteros");
  print("Mujeres solteras: $mujeresSolteras");
}
