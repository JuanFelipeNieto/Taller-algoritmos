import 'dart:io';

void main() {

  stdout.write("Numero de vuelos a procesar: ");
  int numVuelos = int.parse(stdin.readLineSync()!);

  int totalPasajeros = 0;
  int pasajerosSinPago = 0;

  for (int v = 1; v <= numVuelos; v++) {
    print("\nVuelo $v");
    stdout.write("Número de vuelo: ");
    String numVuelo = stdin.readLineSync()!;
    stdout.write("Código de abordo: ");
    String codigoAbordo = stdin.readLineSync()!;

    stdout.write("Número de pasajeros: ");
    int numPasajeros = int.parse(stdin.readLineSync()!);

    double montoTotalVuelo = 0;
    double maxPesoPasajero = -1;
    double minPesoPasajero = 1e9;
    String pasajeroMaxPeso = "";
    String pasajeroMinPeso = "";

    for (int p = 1; p <= numPasajeros; p++) {
      print("\nPasajero $p:");
      stdout.write("Nombre del pasajero: ");
      String nombre = stdin.readLineSync()!;

      stdout.write("Numero de maletas: ");
      int numMaletas = int.parse(stdin.readLineSync()!);

      double pesoTotalPasajero = 0;
      double montoPasajero = 0;
      double maxPesoMaleta = -1;
      String codigoMaletaMayor = "";

      for (int m = 1; m <= numMaletas; m++) {
        stdout.write("Codigo de la maleta $m: ");
        String codigoMaleta = stdin.readLineSync()!;
        stdout.write("Peso de la maleta (Kg): ");
        double pesoMaleta = double.parse(stdin.readLineSync()!);

        double monto = 0;
        if (pesoMaleta > 3 && pesoMaleta <= 6) {
          monto = 600;
        } else if (pesoMaleta > 6 && pesoMaleta <= 9) {
          monto = 1200;
        } else if (pesoMaleta > 9 && pesoMaleta <= 12) {
          monto = 1500;
        } else if (pesoMaleta > 12 && pesoMaleta <= 15) {
          monto = 2000;
        } else if (pesoMaleta > 15) {
          monto = 2500;
        }

        pesoTotalPasajero += pesoMaleta;
        montoPasajero += monto;

        if (pesoMaleta > maxPesoMaleta) {
          maxPesoMaleta = pesoMaleta;
          codigoMaletaMayor = codigoMaleta;
        }
      }

      print(
          "\nPasajero: $nombre, Vuelo: $numVuelo, Codigo: $codigoAbordo, Peso total: ${pesoTotalPasajero.toStringAsFixed(2)} Kg, Monto a pagar: \$${montoPasajero.toStringAsFixed(2)}");
      print(
          "Maleta de mayor peso: Codigo $codigoMaletaMayor, Peso: ${maxPesoMaleta.toStringAsFixed(2)} Kg");

      montoTotalVuelo += montoPasajero;
      totalPasajeros++;

      if (montoPasajero == 0) {
        pasajerosSinPago++;
      }

      if (pesoTotalPasajero > maxPesoPasajero) {
        maxPesoPasajero = pesoTotalPasajero;
        pasajeroMaxPeso = nombre;
      }
      if (pesoTotalPasajero < minPesoPasajero) {
        minPesoPasajero = pesoTotalPasajero;
        pasajeroMinPeso = nombre;
      }
    }

    print(
        "\nVuelo: $numVuelo, Codigo: $codigoAbordo, Pasajero con mayor peso: $pasajeroMaxPeso (${maxPesoPasajero.toStringAsFixed(2)} Kg), Pasajero con menor peso: $pasajeroMinPeso (${minPesoPasajero.toStringAsFixed(2)} Kg)");
    print("Monto total del vuelo: \$${montoTotalVuelo.toStringAsFixed(2)}");
  }

  double porcentajeSinPago =
      (totalPasajeros > 0) ? (pasajerosSinPago / totalPasajeros) * 100 : 0;
  print(
      "\nPorcentaje de pasajeros que no pagaron por equipaje: ${porcentajeSinPago.toStringAsFixed(2)}%");
}
