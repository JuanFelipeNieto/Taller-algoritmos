import 'dart:io';

void main() {
  const int numPersonas = 5;
  const int numBasculas = 10;

  for (int i = 1; i <= numPersonas; i++) {
    print("\nPersona $i");
    print("Ingrese el peso anterior de la persona (kg): ");
    double pesoAnterior = double.parse(stdin.readLineSync()!);

    double sumaPesos = 0;

    for (int j = 1; j <= numBasculas; j++) {
      print("Ingrese peso en bascula $j (kg): ");
      double pesoBascula = double.parse(stdin.readLineSync()!);
      sumaPesos += pesoBascula;
    }

    double promedioActual = sumaPesos / numBasculas;
    double diferencia = promedioActual - pesoAnterior;

    if (diferencia > 0) {
      print("La persona subio ${diferencia.toStringAsFixed(2)} kg");
    } else if (diferencia < 0) {
      print("La persona bajo ${(-diferencia).toStringAsFixed(2)} kg");
    } else {
      print("La persona no tuvo cambio de peso.");
    }
  }
}
