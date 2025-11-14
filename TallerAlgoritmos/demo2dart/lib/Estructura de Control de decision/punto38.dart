import 'dart:io';

void main(List<String> args) {

  print("Ingrese su día de nacimiento:");
  int dia = int.parse(stdin.readLineSync()!);

  print("Ingrese su mes de nacimiento (1-12):");
  int mes = int.parse(stdin.readLineSync()!);

  print("Ingrese su año de nacimiento:");
  int anio = int.parse(stdin.readLineSync()!);

  DateTime hoy = DateTime.now();

  int edad = hoy.year - anio;
  if (mes > hoy.month || (mes == hoy.month && dia > hoy.day)) {
    edad--;
  }

  String signo = "";

  if ((mes == 11 && dia >= 22) || (mes == 12 && dia <= 21)) {
    signo = "Sagitario";
  } else if ((mes == 12 && dia >= 22) || (mes == 1 && dia <= 20)) {
    signo = "Capricornio";
  } else if ((mes == 1 && dia >= 21) || (mes == 2 && dia <= 19)) {
    signo = "Acuario";
  } else if ((mes == 2 && dia >= 20) || (mes == 3 && dia <= 19)) {
    signo = "Piscis";
  } else if ((mes == 3 && dia >= 21) || (mes == 4 && dia <= 20)) {
    signo = "Aries";
  } else if ((mes == 4 && dia >= 21) || (mes == 5 && dia <= 21)) {
    signo = "Tauro";
  } else if ((mes == 5 && dia >= 22) || (mes == 6 && dia <= 21)) {
    signo = "Géminis";
  } else if ((mes == 6 && dia >= 22) || (mes == 7 && dia <= 22)) {
    signo = "Cáncer";
  } else if ((mes == 7 && dia >= 23) || (mes == 8 && dia <= 23)) {
    signo = "Leo";
  } else if ((mes == 8 && dia >= 24) || (mes == 9 && dia <= 22)) {
    signo = "Virgo";
  } else if ((mes == 9 && dia >= 23) || (mes == 10 && dia <= 22)) {
    signo = "Libra";
  } else if ((mes == 10 && dia >= 23) || (mes == 11 && dia <= 21)) {
    signo = "Escorpión";
  } else {
    signo = "Fecha inválida";
  }

  print("\nSigno zodiacal: $signo");
  print("Edad actual: $edad años");
}
