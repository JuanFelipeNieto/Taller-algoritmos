import 'dart:io';

void main(List<String> args) {
  print("Ingrese el valor de N: ");
  int N = int.parse(stdin.readLineSync()!);

  print("Ingrese el valor de K que de be ser menor que N: ");
  int K = int.parse(stdin.readLineSync()!);

  if (K >= N) {
    print("Error: K debe ser menor que N.");
  } else {
    print("\Secuencia descendente desde N hasta K:");
    for (int i = N; i >= K; i--) {
      print(i);
    }
  }
}
