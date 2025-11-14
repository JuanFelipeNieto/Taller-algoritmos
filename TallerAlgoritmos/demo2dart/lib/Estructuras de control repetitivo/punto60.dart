import 'dart:io';

void main() {

  while (true) {
    stdout.write("\nNumero de factura: ");
    String numFac = stdin.readLineSync()!;
    if (numFac == "-1") break;

    stdout.write("Nombre del cliente: ");
    String nomCli = stdin.readLineSync()!;

    stdout.write("Monto de la factura: ");
    double monFac = double.parse(stdin.readLineSync()!);

    stdout.write("Dias despues de la compra en que se realizo el pago: ");
    int dias = int.parse(stdin.readLineSync()!);

    double interes = 0;
    double descuento = 0;
    double totalPagar = monFac;

    if (dias > 60) {
      interes = monFac * 0.08;
      totalPagar += interes;
    } else if (dias >= 31 && dias <= 59) {
      interes = monFac * 0.06;
      totalPagar += interes;
    } else if (dias < 15) {
      descuento = monFac * 0.02;
      totalPagar -= descuento;
    }

    print("Numero de factura: $numFac");
    print("Cliente: $nomCli");
    print("Monto original: \$${monFac.toStringAsFixed(2)}");
    print("Interés de mora: \$${interes.toStringAsFixed(2)}");
    print("Descuento por pronto pago: \$${descuento.toStringAsFixed(2)}");
    print("Monto total a pagar: \$${totalPagar.toStringAsFixed(2)}");
  }

}
