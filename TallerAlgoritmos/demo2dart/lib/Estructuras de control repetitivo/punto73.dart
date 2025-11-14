import 'dart:io';

void main() {
  print("Ingrese la fecha de corte: ");
  String fechaCorte = stdin.readLineSync()!;

  double totalNacionalMaxAgencias = 0;
  int contadorAgencias = 0;

  double totalEstado = 0;
  String agenciaMinEstado = '';
  double montoMinEstado = double.infinity;
  String agenciaMaxEstado = '';
  double montoMaxEstado = double.negativeInfinity;

  while (true) {
    print("\nIngrese codigo de Estado o FIN para terminar: ");
    String? codigoEstado = stdin.readLineSync();
    if (codigoEstado == null || codigoEstado.toUpperCase() == 'FIN') break;

    totalEstado = 0;
    agenciaMinEstado = '';
    montoMinEstado = double.infinity;
    agenciaMaxEstado = '';
    montoMaxEstado = double.negativeInfinity;

    while (true) {
      print("\nIngrese codigo de Agencia o FIN para pasar al siguiente estado: ");
      String? codigoAgencia = stdin.readLineSync();
      if (codigoAgencia == null || codigoAgencia.toUpperCase() == 'FIN') break;

      double montoTotalAgencia = 0;
      String clienteMayorDeuda = '';
      double mayorDeudaCliente = double.negativeInfinity;
      int clientesPendientes = 0;

      while (true) {
        print("\nIngrese codigo de cliente o FIN para pasar a siguente agencia: ");
        String? codigoCliente = stdin.readLineSync();
        if (codigoCliente == null || codigoCliente.toUpperCase() == 'FIN') break;

        print("Ingrese nombre del cliente: ");
        String nombreCliente = stdin.readLineSync()!;

        print("Ingrese dirección del cliente: ");
        String direccionCliente = stdin.readLineSync()!;

        double totalCliente = 0;
        int pagaresPendientes = 0;

        while (true) {
          print("\nIngrese número de pagare o FIN si no hay pagares: ");
          String? numPagare = stdin.readLineSync();
          if (numPagare == null || numPagare.toUpperCase() == 'FIN') break;

          print("Ingrese fecha de vencimiento: ");
          String fechaVenc = stdin.readLineSync()!;

          print("Ingrese monto del pagare: ");
          double monto = double.parse(stdin.readLineSync()!);

          if (fechaVenc.compareTo(fechaCorte) <= 0) {
            totalCliente += monto;
            pagaresPendientes++;
          }

          print("Detalle: Numero: $numPagare | Vencimiento: $fechaVenc | Monto: $monto");
        }

        if (pagaresPendientes > 0) {
          clientesPendientes++;
          print("\nRecibo Cliente");
          print("Codigo: $codigoCliente  Nombre: $nombreCliente | Direccion: $direccionCliente");
          print("Código Estado: $codigoEstado  Codigo Agencia: $codigoAgencia");
          print("Pagares pendientes: $pagaresPendientes  Total pendiente: $totalCliente\n");

          montoTotalAgencia += totalCliente;

          if (totalCliente > mayorDeudaCliente) {
            mayorDeudaCliente = totalCliente;
            clienteMayorDeuda = codigoCliente;
          }
        }
      }

      if (clientesPendientes > 0) {
        print("\nResumen Agencia");
        print("Codigo Agencia: $codigoAgencia  Codigo Estado: $codigoEstado");
        print("Clientes con pagarés pendientes: $clientesPendientes");
        print("Monto total adeudado: $montoTotalAgencia");
        print("Cliente con mayor deuda: $clienteMayorDeuda\n");

        totalEstado += montoTotalAgencia;

        if (montoTotalAgencia > montoMaxEstado) {
          montoMaxEstado = montoTotalAgencia;
          agenciaMaxEstado = codigoAgencia;
        }
        if (montoTotalAgencia < montoMinEstado) {
          montoMinEstado = montoTotalAgencia;
          agenciaMinEstado = codigoAgencia;
        }

        totalNacionalMaxAgencias += montoMaxEstado;
        contadorAgencias++;
      }
    }

    print("\nResumen Estado $codigoEstado");
    print("Monto total adeudado en el estado: $totalEstado");
    print("Agencia con menor monto: $agenciaMinEstado  Monto: $montoMinEstado");
    print("Agencia con mayor monto: $agenciaMaxEstado  Monto: $montoMaxEstado\n");
  }

  if (contadorAgencias > 0) {
    double promedioMaxAgencias = totalNacionalMaxAgencias / contadorAgencias;
    print("Promedio de los montos maximos adeudados por agencias a nivel nacional: $promedioMaxAgencias");
  } else {
    print("No se ingresaron agencias ni clientes.");
  }
}
