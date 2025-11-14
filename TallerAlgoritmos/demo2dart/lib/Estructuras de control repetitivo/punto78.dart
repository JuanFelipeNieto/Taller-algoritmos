import 'dart:io';

void main() {
  const precios = {1: 10.0, 2: 20.0, 3: 30.0};

  print("Ingrese el numero de sucursales:");
  int numSucursales = int.parse(stdin.readLineSync()!);

  int sucursalesCumplen = 0;

  for (int i = 1; i <= numSucursales; i++) {
    print("\nSucursal $i");
    stdout.write("Codigo (2 dígitos): ");
    String codigoSuc = stdin.readLineSync()!;
    stdout.write("Descripción: ");
    String descripcion = stdin.readLineSync()!;
    stdout.write("Monto esperado de venta: ");
    double esperado = double.parse(stdin.readLineSync()!);

    print("Ingrese el numero de puntos de venta para la sucursal $codigoSuc:");
    int numPuntos = int.parse(stdin.readLineSync()!);

    double totalSucursal = 0;
    double mayorComision = 0;
    String codigoMayorComision = "";

    for (int j = 1; j <= numPuntos; j++) {
      print("\nPunto de venta $j");
      stdout.write("Codigo (4 dígitos, inicia con $codigoSuc): ");
      String codigoPunto = stdin.readLineSync()!;

      Map<int, int> unidades = {};
      double totalVentas = 0;

      for (int p = 1; p <= 3; p++) {
        stdout.write("Unidades vendidas del producto $p: ");
        int cant = int.parse(stdin.readLineSync()!);
        unidades[p] = cant;
        totalVentas += cant * precios[p]!;
      }

      double comision = totalVentas * 0.10;
      totalSucursal += totalVentas;

      int prodMenos = unidades.entries.reduce((a, b) => a.value < b.value ? a : b).key;

      if (comision > mayorComision) {
        mayorComision = comision;
        codigoMayorComision = codigoPunto;
      }

      // Imprimir datos del punto
      int totalUnidades = unidades.values.reduce((a, b) => a + b);
      print("\nPunto de venta $codigoPunto");
      print("Total unidades vendidas: $totalUnidades");
      print("Monto neto de venta: \$${totalVentas.toStringAsFixed(2)}");
      print("Comisión pagada: \$${comision.toStringAsFixed(2)}");
      print("Producto menos vendido: $prodMenos");
    }

    double porcentaje = (totalSucursal / esperado) * 100;
    if (totalSucursal >= esperado) sucursalesCumplen++;

    print("\nRESULTADOS SUCURSAL $codigoSuc");
    print("Descripcion: $descripcion");
    print("Monto total vendido: \$${totalSucursal.toStringAsFixed(2)}");
    print("Porcentaje de meta alcanzado: ${porcentaje.toStringAsFixed(2)}%");
    print("Punto con mayor comision: $codigoMayorComision (\$${mayorComision.toStringAsFixed(2)})");
  }

  double porcentajeCumplieron = (sucursalesCumplen / numSucursales) * 100;
  print("\nRESULTADOS NACIONALES");
  print("Porcentaje de sucursales que alcanzaron su meta: ${porcentajeCumplieron.toStringAsFixed(2)}%");
}
