import 'dart:io';

void main(List<String> args) {
  // --- Matemática ---
  print("Ingrese la nota del examen de matematicas:");
  double examenMat = double.parse(stdin.readLineSync()!);

  print("Ingrese las tres notas de tareas de matematicas:");
  double tareaMat1 = double.parse(stdin.readLineSync()!);
  double tareaMat2 = double.parse(stdin.readLineSync()!);
  double tareaMat3 = double.parse(stdin.readLineSync()!);

  double promTareasMat = (tareaMat1 + tareaMat2 + tareaMat3) / 3;
  double notaMat = (examenMat * 0.90) + (promTareasMat * 0.10);

  print("\nIngrese la nota del examen de fisica:");
  double examenFis = double.parse(stdin.readLineSync()!);

  print("Ingrese las dos notas de tareas de fisica:");
  double tareaFis1 = double.parse(stdin.readLineSync()!);
  double tareaFis2 = double.parse(stdin.readLineSync()!);

  double promTareasFis = (tareaFis1 + tareaFis2) / 2;
  double notaFis = (examenFis * 0.80) + (promTareasFis * 0.20);

  print("\nIngrese la nota del examen de quimica:");
  double examenQuim = double.parse(stdin.readLineSync()!);

  print("Ingrese las tres notas de tareas de quimica:");
  double tareaQuim1 = double.parse(stdin.readLineSync()!);
  double tareaQuim2 = double.parse(stdin.readLineSync()!);
  double tareaQuim3 = double.parse(stdin.readLineSync()!);

  double promTareasQuim = (tareaQuim1 + tareaQuim2 + tareaQuim3) / 3;
  double notaQuim = (examenQuim * 0.85) + (promTareasQuim * 0.15);

  double promedioGeneral = (notaMat + notaFis + notaQuim) / 3;


  print("Promedio Matematicas: $notaMat");
  print("Promedio Fisica: $notaFis");
  print("Promedio Quimica: $notaQuim");
  print("Promedio general: $promedioGeneral");
}
