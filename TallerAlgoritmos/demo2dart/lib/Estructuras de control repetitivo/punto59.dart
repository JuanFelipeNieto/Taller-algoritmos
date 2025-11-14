import 'dart:io';

void main() {
  // Variables de control
  double menorProg = double.maxFinite;
  double sumaProg = 0;
  int contAlumnos = 0;
  int sinIngles = 0;
  int conIngles = 0;
  int aprobaronTodas = 0;
  int reprobaronMate = 0;
  int presentaronMate = 0;

  while (true) {
    print("\nIngrese las notas del alumno:");

    stdout.write("Matematicas: ");
    double mate = double.parse(stdin.readLineSync()!);
    if (mate == -1) break; 

    stdout.write("Programacion: ");
    double prog = double.parse(stdin.readLineSync()!);

    stdout.write("Ingles: ");
    double ingles = double.parse(stdin.readLineSync()!);

    contAlumnos++;

    if (prog < menorProg) menorProg = prog;

    sumaProg += prog;

    if (ingles == 0) {
      sinIngles++;
    } else {
      conIngles++;
    }

    if (mate >= 10 && prog >= 10 && ingles >= 10) {
      aprobaronTodas++;
    }

    if (mate > 0) {
      presentaronMate++;
      if (mate < 10) reprobaronMate++;
    }
  }

  if (contAlumnos == 0) {
    print("No se ingresaron alumnos.");
    return;
  }

  // Calcular resultados
  double promedioProg = sumaProg / contAlumnos;
  double porcSinIngles = conIngles > 0 ? (sinIngles / conIngles) * 100 : 0;
  double porcReproMate = presentaronMate > 0 ? (reprobaronMate / presentaronMate) * 100 : 0;

  print("Porcentaje de alumnos sin examen de ingles respecto a los que si: ${porcSinIngles.toStringAsFixed(2)}%");
  print("Alumnos que aprobaron todas las materias: $aprobaronTodas");
  print("Promedio general en Programacion: ${promedioProg.toStringAsFixed(2)}");
  print("Porcentajede alumnos que reprobaron Matematicas: ${porcReproMate.toStringAsFixed(2)}%");
}
