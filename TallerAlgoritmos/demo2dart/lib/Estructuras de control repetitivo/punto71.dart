import 'dart:io';

void main() {
  int totalNinos = 0;
  int tachira = 0;
  int distritoCapital = 0;

  int grupo1 = 0;
  int grupo2 = 0;
  int grupo3 = 0; 
  int grupo4 = 0; 

  int ninos = 0;
  int ninas = 0;

  while (true) {
    print("\nIngrese el nombre del niño: ");
    String? nombre = stdin.readLineSync();
    if (nombre == null || nombre.toUpperCase() == 'FIN') break;

    print("Ingrese sexo (M o F): ");
    String sexo = stdin.readLineSync()!.toUpperCase();

    print("Ingrese edad en años: ");
    int edad = int.parse(stdin.readLineSync()!);

    print("Ingrese nombre del orfanatorio: ");
    String orfanato = stdin.readLineSync()!;

    print("Ingrese estado donde se ubica el orfanato: ");
    String estado = stdin.readLineSync()!.toUpperCase();

    totalNinos++;

    if (estado == "Tachira" || estado == "Tachira") tachira++;
    if (estado == "Distrito capital") distritoCapital++;

    if (edad < 1) {
      grupo1++;
    } else if (edad >= 1 && edad <= 3) {
      grupo2++;
    } else if (edad >= 4 && edad <= 6) {
      grupo3++;
    } else {
      grupo4++;
    }

    if (sexo == "M") {
      ninos++;
    } else if (sexo == "F") {
      ninas++;
    }
  }

  if (totalNinos > 0) {
    double porcTachira = (tachira / totalNinos) * 100;
    double porcDistrito = (distritoCapital / totalNinos) * 100;
    double porcNinos = (ninos / totalNinos) * 100;
    double porcNinas = (ninas / totalNinos) * 100;

    print("Porcentaje de huerfanos en Tachira: ${porcTachira.toStringAsFixed(2)}%");
    print("Porcentaje de huerfanos en Distrito Capital: ${porcDistrito.toStringAsFixed(2)}%");

    print("\nNumero de huerfanos por grupo de edad:");
    print("Grupo 1 (<1 año): $grupo1");
    print("Grupo 2 (1-3 años): $grupo2");
    print("Grupo 3 (4-6 años): $grupo3");
    print("Grupo 4 (>6 años): $grupo4");

    print("\nCantidad por sexo:");
    print("Niños: $ninos (${porcNinos.toStringAsFixed(2)}%)");
    print("Niñas: $ninas (${porcNinas.toStringAsFixed(2)}%)");
  } else {
    print("No se ingresaron datos de huerfanos.");
  }
}
