import 'dart:io';

void main(List<String> args) {

  print("Ingrese el monto total de la compra: ");
  double monto = double.parse(stdin.readLineSync()!);

  double inversion = 0, prestamoBanco = 0, creditoFabricante = 0, intereses = 0;

  if (monto > 500000) {
    inversion = monto * 0.55; 
    prestamoBanco = monto * 0.30; 
    creditoFabricante = monto - inversion - prestamoBanco; 
  } else {
    inversion = monto * 0.70;
    creditoFabricante = monto - inversion; 
  }

  intereses = creditoFabricante * 0.20; 

  print("Inversion propia: \$${inversion.toStringAsFixed(2)}");
  print("Credito al fabricante: \$${creditoFabricante.toStringAsFixed(2)}");
  print("Intereses a pagar: \$${intereses.toStringAsFixed(2)}");

  if (monto > 500000) {
    print("Préstamo al banco: \$${prestamoBanco.toStringAsFixed(2)}");
  }
}
