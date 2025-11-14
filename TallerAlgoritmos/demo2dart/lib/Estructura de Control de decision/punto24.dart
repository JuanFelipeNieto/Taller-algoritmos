import 'dart:io';

void main(List<String> args) {

  print("Ingrese la cantidad invertida en el banco:");
  double inversion = double.parse(stdin.readLineSync()!);

  print("Ingrese la tasa de interes anual:");
  double tasa = double.parse(stdin.readLineSync()!);

  print("Ingrese el tiempo de la inversion en años:");
  double tiempo = double.parse(stdin.readLineSync()!);

  double intereses = (inversion * tasa * tiempo) / 100;

  double totalFinal;
  if (intereses > 7000) {
    totalFinal = inversion + intereses; 
    print("\nLos intereses superan 7000, se reinvertiran.");
  } else {
    totalFinal = inversion;
    print("\nLos intereses no superan 7000, no se reinvertiran.");
  }

  print("Intereses generados: $intereses");
  print("Monto final en la cuenta: $totalFinal");
}
