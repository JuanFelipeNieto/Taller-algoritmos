import 'dart:io';

void main() {
  print("Ingrese la cantidad de estados:");
  int cantEstados = int.parse(stdin.readLineSync()!);

  List<String> nombreEstado = [];
  List<String> codigoEstado = [];
  List<double> montoTotalEstado = [];
  List<int> totalCiudadesEstado = [];
  List<int> noCumplenEstado = [];
  List<int> ciudades4060Estado = [];

  for (int e = 0; e < cantEstados; e++) {
    print("\n=== Estado ${e + 1} ===");
    stdout.write("Codigo del Estado (2 digitos): ");
    String codEstado = stdin.readLineSync()!;
    stdout.write("Nombre del Estado: ");
    String nomEstado = stdin.readLineSync()!;

    codigoEstado.add(codEstado);
    nombreEstado.add(nomEstado);
    montoTotalEstado.add(0);
    totalCiudadesEstado.add(0);
    noCumplenEstado.add(0);
    ciudades4060Estado.add(0);

    stdout.write("Cantidad de ciudades del estado: ");
    int cantCiudades = int.parse(stdin.readLineSync()!);
    totalCiudadesEstado[e] = cantCiudades;

    for (int c = 0; c < cantCiudades; c++) {
      print("\n--- Ciudad ${c + 1} ---");
      stdout.write("Codigo de la ciudad (3 digitos, ultimos dos = estado): ");
      String codCiudad = stdin.readLineSync()!;
      stdout.write("Nombre de la ciudad: ");
      String nomCiudad = stdin.readLineSync()!;
      stdout.write("Cantidad de unidades esperadas: ");
      int unidadesEsperadas = int.parse(stdin.readLineSync()!);

      int totalUnidades = 0;
      double montoBruto = 0;
      double comisionTienda = 0;
      double comisionCalle = 0;
      double mayorMontoNeto = 0;
      String codCanalMayor = "";
      int menorUnidades = 999999;
      String codVendedorMenor = "";

      stdout.write("Cantidad de vendedores en esta ciudad: ");
      int cantVendedores = int.parse(stdin.readLineSync()!);

      for (int v = 0; v < cantVendedores; v++) {
        print("\nVendedor ${v + 1}:");
        stdout.write("Codigo del vendedor (5 digitos): ");
        String codVendedor = stdin.readLineSync()!;
        stdout.write("Codigo del canal (4 digitos): ");
        String codCanal = stdin.readLineSync()!;
        stdout.write("Unidades vendidas: ");
        int unidadesVendidas = int.parse(stdin.readLineSync()!);
        stdout.write("Monto total vendido: ");
        double monto = double.parse(stdin.readLineSync()!);

        totalUnidades += unidadesVendidas;
        montoBruto += monto;

        if (codVendedor.startsWith("11")) {
          comisionTienda += monto * 0.10;
        } else if (codVendedor.startsWith("12")) {
          comisionCalle += monto * 0.15;
        }

        double montoNeto = monto -
            (codVendedor.startsWith("11") ? monto * 0.10 : monto * 0.15);

        if (montoNeto > mayorMontoNeto) {
          mayorMontoNeto = montoNeto;
          codCanalMayor = codCanal;
        }

        if (unidadesVendidas < menorUnidades) {
          menorUnidades = unidadesVendidas;
          codVendedorMenor = codVendedor;
        }
      }

      print("\n=== RESULTADOS CIUDAD ===");
      print("Codigo: $codCiudad");
      print("Nombre: $nomCiudad");
      print("Total unidades vendidas: $totalUnidades");
      print("Monto bruto: ${montoBruto.toStringAsFixed(2)}");
      print("Comision vendedores de tienda: ${comisionTienda.toStringAsFixed(2)}");
      print("Comision vendedores de calle: ${comisionCalle.toStringAsFixed(2)}");
      print("Canal con mayor monto neto: $codCanalMayor");
      print("Vendedor con menor unidades vendidas: $codVendedorMenor");

      montoTotalEstado[e] += montoBruto;

      if (totalUnidades < unidadesEsperadas) {
        noCumplenEstado[e]++;
      }

      double porcentaje = (totalUnidades - unidadesEsperadas) / unidadesEsperadas * 100;
      if (porcentaje >= 40 && porcentaje <= 60) {
        ciudades4060Estado[e]++;
      }
    }
  }

  print("\n======= RESULTADOS POR ESTADO =======");
  for (int e = 0; e < cantEstados; e++) {
    print("\nEstado: ${nombreEstado[e]} (${
        codigoEstado[e]
    })");
    print("Monto neto vendido: ${montoTotalEstado[e].toStringAsFixed(2)}");
    double porcNoCumplen = (noCumplenEstado[e] / totalCiudadesEstado[e]) * 100;
    print("Porcentaje de ciudades que no alcanzaron lo esperado: ${porcNoCumplen.toStringAsFixed(2)}%");
    print("Ciudades con ventas entre 40% y 60% por encima de lo esperado: ${ciudades4060Estado[e]}");
  }
}
