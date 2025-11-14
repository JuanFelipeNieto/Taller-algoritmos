import 'dart:io';

void main(List<String> args) {
  print("Ingrese su primera nota: ");
  double n1 = double.parse(stdin.readLineSync()!);

  print("Ingrese su segunda nota: ");
  double n2 = double.parse(stdin.readLineSync()!);

  print("Ingrese su tercera nota: ");
  double n3 = double.parse(stdin.readLineSync()!);

  double promedioNotas = (n1 + n2 + n3) / 3;

  print("Ingrese la nota del examen final: ");
  double examen_final = double.parse(stdin.readLineSync()!);

  print("Ingrese la nota del trabajo final: ");
  double trabajo_final = double.parse(stdin.readLineSync()!);

  double calificacion_final =
      (promedioNotas * 0.55) + (examen_final * 0.30) + (trabajo_final * 0.15);

  print("El promedio de sus notas es de: $calificacion_final");
}

