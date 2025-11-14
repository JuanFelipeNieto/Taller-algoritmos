import 'dart:io';

void main() {

  const int totalCuestionarios = 64;
  const int totalPreguntas = 23;

  double sumaPromedios = 0;
  double promedioMasAlto = 0;
  double promedioMasBajo = 5;
  int numAlto = 0;
  int numBajo = 0;

  int menoresA3 = 0;
  int mayoresA4 = 0;
  int entre4_5y5 = 0;

  for (int i = 1; i <= totalCuestionarios; i++) {
    print("\nCuestionario #$i");

    stdout.write("Ingrese el total de puntos obtenidos: ");
    double totalPuntos = double.parse(stdin.readLineSync()!);

    double promedio = totalPuntos / totalPreguntas;
    print("Promedio del cuestionario #$i: ${promedio.toStringAsFixed(2)}");

    sumaPromedios += promedio;

    if (promedio > promedioMasAlto) {
      promedioMasAlto = promedio;
      numAlto = i;
    }

    if (promedio < promedioMasBajo) {
      promedioMasBajo = promedio;
      numBajo = i;
    }

    if (promedio < 3) menoresA3++;
    if (promedio > 4) mayoresA4++;
    if (promedio >= 4.5 && promedio <= 5) entre4_5y5++;
  }

  double promedioGeneral = sumaPromedios / totalCuestionarios;
  double porcentajeA = (mayoresA4 == 0)
      ? 0
      : (menoresA3 / mayoresA4) * 100; 
  double porcentajeB = (entre4_5y5 / totalCuestionarios) * 100;

  print("Promedio general de todos los cuestionarios: ${promedioGeneral.toStringAsFixed(2)}");
  print("Promedio mas alto: ${promedioMasAlto.toStringAsFixed(2)} (Cuestionario #$numAlto)");
  print("Promedio mas bajo: ${promedioMasBajo.toStringAsFixed(2)} (Cuestionario #$numBajo)");
  print("Porcentaje de promedios < 3 respecto a los > 4: ${porcentajeA.toStringAsFixed(2)}%");
  print("Porcentaje de promedios entre 4.5 y 5 respecto al total: ${porcentajeB.toStringAsFixed(2)}%");
}
