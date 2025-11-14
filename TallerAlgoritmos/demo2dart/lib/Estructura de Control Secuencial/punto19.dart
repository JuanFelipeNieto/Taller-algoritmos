import 'dart:io';

void main(List<String> args) {

  print("Ingrese el monto total del presupuesto anual del hospital:");
  double presupuesto = double.parse(stdin.readLineSync()!);

  double ginecologia = presupuesto * 0.40;
  double traumatologia = presupuesto * 0.30;
  double pediatria = presupuesto * 0.30;

  print("Ginecologia: $ginecologia Bolivares");
  print("Traumatologia: $traumatologia Bolivares");
  print("Pediatria: $pediatria Bolivares");
}
