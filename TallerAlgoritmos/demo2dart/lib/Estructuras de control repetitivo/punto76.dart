import 'dart:io';

void main() {
  print("Ingrese el numero de grupos: ");
  int g = int.parse(stdin.readLineSync()!);

  double sumaGeneral = 0; 

  for (int i = 1; i <= g; i++) {
    print("\nGrupo $i");
    print("Ingrese el numero de alumnos en el grupo $i: ");
    int n = int.parse(stdin.readLineSync()!);

    double sumaGrupo = 0; 

    for (int j = 1; j <= n; j++) {
      print("\nAlumno $j del grupo $i");
      print("Ingrese el numero de materias que cursa el alumno $j: ");
      int m = int.parse(stdin.readLineSync()!);

      double sumaAlumno = 0;

      for (int k = 1; k <= m; k++) {
        print("\nMateria $k del alumno $j");
        double sumaMateria = 0;

        for (int c = 1; c <= 3; c++) {
          print("Ingrese calificacion $c: ");
          double calif = double.parse(stdin.readLineSync()!);
          sumaMateria += calif;
        }

        double promedioMateria = sumaMateria / 3;
        print("Promedio de la materia $k: ${promedioMateria.toStringAsFixed(2)}");

        sumaAlumno += promedioMateria;
      }

      double promedioAlumno = sumaAlumno / m;
      print("Promedio del alumno $j: ${promedioAlumno.toStringAsFixed(2)}");

      sumaGrupo += promedioAlumno;
    }

    double promedioGrupo = sumaGrupo / n;
    print("\nPromedio del grupo $i: ${promedioGrupo.toStringAsFixed(2)}");

    sumaGeneral += promedioGrupo;
  }

  double promedioGeneral = sumaGeneral / g;
  print("Promedio general de todos los grupos: ${promedioGeneral.toStringAsFixed(2)}");
}
