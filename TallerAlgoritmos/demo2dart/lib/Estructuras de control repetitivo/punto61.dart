import 'dart:io';

void main() {

  stdout.write("Ingrese el primer numero (multiplicando): ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Ingrese el segundo numero (multiplicador): ");
  int b = int.parse(stdin.readLineSync()!);

  int multiplicando = a;
  int multiplicador = b;
  int suma = 0;

  print("\nProceso:");
  print("Multiplicando\tMultiplicador\t¿Se suma?");

  while (multiplicando >= 1) {
    bool impar = multiplicando % 2 != 0;

    print("$multiplicando\t\t$multiplicador\t\t${impar ? "Sí" : "No"}");

    if (impar) {
      suma += multiplicador;
    }

    multiplicando = multiplicando ~/ 2;
    multiplicador = multiplicador * 2;
  }

  
  print("\nResultado final:");
  print("La multiplicacion de $a x $b es = $suma");
}
