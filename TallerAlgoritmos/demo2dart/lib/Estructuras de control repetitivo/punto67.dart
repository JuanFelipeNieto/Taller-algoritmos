import 'dart:io';

void main() {
  double deudaTotal = 12775;
  double primerPago = 100;
  double diferencia = 125;

  double sumaPagos = 0;
  int numPagos = 0;

  print("Pago\tMonto\t\tDeuda pendiente");

  while (sumaPagos < deudaTotal) {
    numPagos++;
    double pagoActual = primerPago + (numPagos - 1) * diferencia;
    sumaPagos += pagoActual;

    double deudaPendiente = deudaTotal - sumaPagos;
    if (deudaPendiente < 0) deudaPendiente = 0;

    print(
        "$numPagos\t${pagoActual.toStringAsFixed(2)}\t\t${deudaPendiente.toStringAsFixed(2)}");
  }

  double ultimoPago = primerPago + (numPagos - 1) * diferencia;

  print("\nNumero de pagos: $numPagos");
  print("Monto del ultimo pago: ${ultimoPago.toStringAsFixed(2)}");
}
