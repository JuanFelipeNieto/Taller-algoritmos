import 'dart:io';
import 'dart:math';

void main() {
  const double G = 6.67259e-11; 
  const double M = 5.97e24; 

  double fuerzaMayor = double.negativeInfinity;
  double fuerzaMenor = double.infinity;
  double sumaFuerza = 0;

  double masaMayor = double.negativeInfinity;
  double sumaMasa = 0;

  double alturaMayor = double.negativeInfinity;
  double alturaMenor = double.infinity;

  int contador = 0;

  while (true) {
    print("\nIngrese el nombre del satelite o escriba FIN para terminar: ");
    String? nombre = stdin.readLineSync();
    if (nombre == null || nombre.toUpperCase() == 'FIN') break;

    print("Ingrese país del satelite: ");
    String pais = stdin.readLineSync()!;

    print("Ingrese masa del satelite (kg): ");
    double masa = double.parse(stdin.readLineSync()!);

    print("Ingrese altura del satélite (m): ");
    double altura = double.parse(stdin.readLineSync()!);

    double fuerza = G * masa * M / pow(altura, 2);

    print("\nFuerza de atraccion del satelite $nombre: ${fuerza.toStringAsExponential(3)} N");

    contador++;
    sumaFuerza += fuerza;
    sumaMasa += masa;

    if (fuerza > fuerzaMayor) fuerzaMayor = fuerza;
    if (fuerza < fuerzaMenor) fuerzaMenor = fuerza;

    if (masa > masaMayor) masaMayor = masa;

    if (altura > alturaMayor) alturaMayor = altura;
    if (altura < alturaMenor) alturaMenor = altura;
  }

  if (contador > 0) {
    double promedioFuerza = sumaFuerza / contador;
    double promedioMasa = sumaMasa / contador;

    print("Mayor fuerza de atraccion: ${fuerzaMayor.toStringAsExponential(3)} N");
    print("Menor fuerza de atraccion: ${fuerzaMenor.toStringAsExponential(3)} N");
    print("Fuerza promedio: ${promedioFuerza.toStringAsExponential(3)} N");
    print("Mayor masa de satelites: ${masaMayor.toStringAsFixed(2)} kg");
    print("Masa promedio de satelites: ${promedioMasa.toStringAsFixed(2)} kg");
    print("Mayor altura de satelites: ${alturaMayor.toStringAsFixed(2)} m");
    print("Menor altura de satelites: ${alturaMenor.toStringAsFixed(2)} m");
  } else {
    print("No se ingresaron satelites.");
  }
}
