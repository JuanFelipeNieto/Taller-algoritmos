void main() {
  int contador = 0;
  int num = 2; 

  print("Los tres primeros números perfectos son:");

  while (contador < 3) {
    int sumaDivisores = 0;

    for (int i = 1; i <= num ~/ 2; i++) {
      if (num % i == 0) {
        sumaDivisores += i;
      }
    }

    if (sumaDivisores == num) {
      print(num);
      contador++;
    }

    num++;
  }
}
