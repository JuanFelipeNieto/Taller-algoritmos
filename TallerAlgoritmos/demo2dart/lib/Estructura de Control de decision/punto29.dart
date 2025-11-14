import 'dart:io';

void main(List<String> args) {

  print("Ingrese las ventas del Departamento 1: ");
  double depto1 = double.parse(stdin.readLineSync()!);

  print("Ingrese las ventas del Departamento 2: ");
  double depto2 = double.parse(stdin.readLineSync()!);

  print("Ingrese las ventas del Departamento 3: ");
  double depto3 = double.parse(stdin.readLineSync()!);

  print("Ingrese el salario mensual de cada vendedor: ");
  double salario = double.parse(stdin.readLineSync()!);

  double totalVentas = depto1 + depto2 + depto3;

  double limite = totalVentas * 0.33;

  double pagoDepto1 = (depto1 > limite) ? salario + (salario * 0.20) : salario;
  double pagoDepto2 = (depto2 > limite) ? salario + (salario * 0.20) : salario;
  double pagoDepto3 = (depto3 > limite) ? salario + (salario * 0.20) : salario;

  print("Total de ventas: $totalVentas");
  print("Limite: $limite");

  print("Pago Departamento 1: $pagoDepto1");
  print("Pago Departamento 2: $pagoDepto2");
  print("Pago Departamento 3: $pagoDepto3");
}
