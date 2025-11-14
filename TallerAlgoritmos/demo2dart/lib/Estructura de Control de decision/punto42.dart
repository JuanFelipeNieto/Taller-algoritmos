import 'dart:io';

void main(List<String> args) {
  print("Ingrese la edad en año y mes: ");
  double edad = double.parse(stdin.readLineSync()!);

  print("Ingrese el nivel de hemoglobina: ");
  double hemoglobina = double.parse(stdin.readLineSync()!);

  print("Ingrese el sexo (M o F): ");
  String sexo = stdin.readLineSync()!.toUpperCase();

  double min = 0, max = 0;

  if (edad >= 0 && edad <= (1 / 12)) { 
    min = 13;
    max = 26;
  } else if (edad > (1 / 12) && edad <= 0.5) { 
    min = 10;
    max = 18;
  } else if (edad > 0.5 && edad <= 1) { 
    min = 11;
    max = 15;
  } else if (edad > 1 && edad <= 5) {
    min = 11.5;
    max = 15;
  } else if (edad > 5 && edad <= 10) {
    min = 12.6;
    max = 15.5;
  } else if (edad > 10 && edad <= 15) {
    min = 13;
    max = 15.5;
  } else if (edad > 15 && sexo == 'F') {
    min = 12;
    max = 16;
  } else if (edad > 15 && sexo == 'M') {
    min = 14;
    max = 18;
  } else {
    print("Datos fuera de rango o invalidos.");
    return;
  }

  String resultado = (hemoglobina < min) ? "Positivo para anemia" : "Negativo para anemia";

  print("Edad: $edad años");
  print("Sexo: ${sexo == 'M' ? 'Masculino' : 'Femenino'}");
  print("Nivel de hemoglobina: $hemoglobina g%");
  print("Rango normal: $min - $max g%");
  print("Diagnóstico: $resultado");
}
