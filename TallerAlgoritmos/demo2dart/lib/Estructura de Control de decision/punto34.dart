import 'dart:io';

void main(List<String> args) {

  print("Ingrese la categoria del trabajador: ");
  int categoria = int.parse(stdin.readLineSync()!);

  print("Ingrese el sueldo actual del trabajador: ");
  double sueldo = double.parse(stdin.readLineSync()!);

  double aumento = 0;

  if (categoria == 1) {
    aumento = sueldo * 0.15;
  } else if (categoria == 2) {
    aumento = sueldo * 0.10;
  } else if (categoria == 3) {
    aumento = sueldo * 0.08;
  } else if (categoria == 4) {
    aumento = sueldo * 0.07;
  } else {
    print("Categoria no valida.");
    return; 
  }

  double nuevoSueldo = sueldo + aumento;

  print("Categoria del trabajador: $categoria");
  print("Sueldo anterior: $sueldo");
  print("Aumento aplicado: $aumento");
  print("Nuevo sueldo: $nuevoSueldo");
}
