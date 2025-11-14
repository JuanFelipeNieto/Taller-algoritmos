import 'dart:io';

void main(List<String> args) {
  print("Ingrese el monto de la hipoteca: ");
  double hipoteca = double.parse(stdin.readLineSync()!);

  print("Ingrese el monto total de la inversion: ");
  double inversionTotal = double.parse(stdin.readLineSync()!);

  double inversionPersona = 0;
  double inversionSocio = 0;

  if (hipoteca < 1000000) {
    inversionPersona = inversionTotal * 0.5;
    inversionSocio = inversionTotal * 0.5;
  } else {
    inversionPersona = hipoteca;
    double restante = inversionTotal - hipoteca;

    if (restante > 0) {
      inversionPersona += restante / 2;
      inversionSocio = restante / 2;
    }
  }

  print("Monto de la hipoteca: $hipoteca");
  print("Inversión total planeada: $inversionTotal");
  print("Aporte de la persona: $inversionPersona");
  print("Aporte del socio: $inversionSocio");
}
