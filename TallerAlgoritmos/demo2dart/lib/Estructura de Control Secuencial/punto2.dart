import 'dart:collection';
import 'package:demo2dart/operaciones.dart' as demo2dart;

void main(List<String> args) {
  double dinero_invertido = 1000000;
  double intereses = dinero_invertido * 0.02;

  double total = dinero_invertido + intereses;
  print("Interes en el mes: $intereses");
  print("Usted ganara $total este mes");
}
