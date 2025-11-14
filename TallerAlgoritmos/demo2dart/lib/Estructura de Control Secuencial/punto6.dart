import 'dart:io';

void main(List<String> args) {
  print("Ingrese la cantidad de hombres que hay en el salón: ");
  int hombres = int.parse(stdin.readLineSync()!);

  print("Ingrese la cantidad de mujeres que hay en el salón: ");
  int mujeres = int.parse(stdin.readLineSync()!);

  int total = hombres + mujeres;
  double porcentaje_hombres = (hombres * 100) / total;
  double porcentaje_mujeres = (mujeres * 100) / total;

  print(
    "El porcentaje de hombres en el salón es de $porcentaje_hombres% y el de mujeres es de $porcentaje_mujeres%");
}
