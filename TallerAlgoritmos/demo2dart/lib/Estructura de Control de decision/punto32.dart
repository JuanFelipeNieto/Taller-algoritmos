import 'dart:io';
import 'dart:math';

void main(List<String> args) {

  print("Ingrese el valor de P: ");
  int P = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de Q: ");
  int Q = int.parse(stdin.readLineSync()!);

  num expresion = pow(P, 3) + pow(Q, 4) - 2 * pow(P, 2);

  if (expresion > 680) {
    print("\nLa expresion se cumple.");
    print("P = $P");
    print("Q = $Q");
  } else {
    print("\nLa expresion no se cumple.");
  }
}
