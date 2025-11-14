import 'dart:io';

void main() {

  double sumaNinos = 0, sumaJovenes = 0, sumaAdultos = 0, sumaViejos = 0;
  int contNinos = 0, contJovenes = 0, contAdultos = 0, contViejos = 0;

  print("Promedio de peso por categoria");

  for (int i = 1; i <= 100; i++) {
    print("\nPersona #$i");

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Peso (kg): ");
    double peso = double.parse(stdin.readLineSync()!);

    // Clasificación según la edad
    if (edad >= 0 && edad <= 12) {
      sumaNinos += peso;
      contNinos++;
    } else if (edad >= 13 && edad <= 29) {
      sumaJovenes += peso;
      contJovenes++;
    } else if (edad >= 30 && edad <= 59) {
      sumaAdultos += peso;
      contAdultos++;
    } else if (edad >= 60) {
      sumaViejos += peso;
      contViejos++;
    } else {
      print("Edad invalida. No se contabiliza.");
    }
  }

  double promNinos = contNinos > 0 ? sumaNinos / contNinos : 0;
  double promJovenes = contJovenes > 0 ? sumaJovenes / contJovenes : 0;
  double promAdultos = contAdultos > 0 ? sumaAdultos / contAdultos : 0;
  double promViejos = contViejos > 0 ? sumaViejos / contViejos : 0;

  print("Promedio peso Niños: ${promNinos.toStringAsFixed(2)} kg");
  print("Promedio peso Jovenes: ${promJovenes.toStringAsFixed(2)} kg");
  print("Promedio peso Adultos: ${promAdultos.toStringAsFixed(2)} kg");
  print("Promedio peso Viejos: ${promViejos.toStringAsFixed(2)} kg");
}
