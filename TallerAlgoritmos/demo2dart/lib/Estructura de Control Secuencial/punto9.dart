import 'dart:io';

void main(List<String> args) {
  print("Horas trabajadas: ");
  int horas_trabajadas = int.parse(stdin.readLineSync()!);

  print("Precio por hora: ");
  double precio_hora = double.parse(stdin.readLineSync()!);

  double salarioEnBruto = horas_trabajadas * precio_hora;
  double descuento = salarioEnBruto * 0.20;
  double salario_neto = salarioEnBruto - descuento;

  print("El salario en bruto es de: $salarioEnBruto.");
  print("Descuento (20%): $descuento.");
  print("El salario neto es de: $salario_neto.");
}
