import 'dart:collection';
import 'package:demo2dart/operaciones.dart' as demo2dart;

void main(List<String> args) {
  double sueldo_base = 1500000;
  double venta1 = 20000;
  double venta2 = 50000;
  double venta3 = 100000;
  double comision = 0.10;
  double totalventas = venta1 + venta2 + venta3;
  double totalcomision = totalventas * comision;
  double totalmes = sueldo_base + totalcomision;

  print(
    "Su sueldo base es de : $sueldo_base \nEl total que usted recibira este mes teniendo en cuenta las comisiones es de: $totalmes ",
  );
}
