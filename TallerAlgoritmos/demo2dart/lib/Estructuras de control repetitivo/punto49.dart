import 'dart:io';

void main(List<String> args) {
  int totalPersonas = 100;

  int tresCorrectas = 0;
  int primeraYsegunda = 0;
  int primeraYtercera = 0;
  int segundaYtercera = 0;
  int primeraAlMenos = 0;
  int segundaAlMenos = 0;
  int terceraAlMenos = 0;
  int ninguna = 0;

  print("Ingrese los resultados de las 100 personas:");

  for (int i = 1; i <= totalPersonas; i++) {
    print("\nPersona $i:");

    stdout.write("Respondio correctamente la pregunta 1? ");
    int p1 = int.parse(stdin.readLineSync()!);

    stdout.write("Respondio correctamente la pregunta 2? ");
    int p2 = int.parse(stdin.readLineSync()!);

    stdout.write("Respondio correctamente la pregunta 3? ");
    int p3 = int.parse(stdin.readLineSync()!);

    // Las tres correctas
    if (p1 == 1 && p2 == 1 && p3 == 1) tresCorrectas++;

    // Solo primera y segunda
    if (p1 == 1 && p2 == 1 && p3 == 0) primeraYsegunda++;

    // Solo primera y tercera
    if (p1 == 1 && p2 == 0 && p3 == 1) primeraYtercera++;

    // Solo segunda y tercera
    if (p1 == 0 && p2 == 1 && p3 == 1) segundaYtercera++;

    if (p1 == 1) primeraAlMenos++;

    // Segunda al menos
    if (p2 == 1) segundaAlMenos++;

    // Tercera al menos
    if (p3 == 1) terceraAlMenos++;

    // Ninguna correcta
    if (p1 == 0 && p2 == 0 && p3 == 0) ninguna++;
  }

  print("Las tres correctas: $tresCorrectas");
  print("Solo la primera y la segunda: $primeraYsegunda");
  print("Solo la primera y la tercera: $primeraYtercera");
  print("Solo la segunda y la tercera: $segundaYtercera");
  print("Al menos la primera: $primeraAlMenos");
  print("Al menos la segunda: $segundaAlMenos");
  print("Al menos la tercera: $terceraAlMenos");
  print("Ninguna correcta: $ninguna");
}
