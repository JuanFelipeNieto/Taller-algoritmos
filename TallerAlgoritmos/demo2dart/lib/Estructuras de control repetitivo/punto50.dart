void main(List<String> args) {
  int suma = 0;

  for (int i = 97; i <= 1003; i++) {
    if (i % 2 == 0) {
      suma += i;
    }
  }

  print("La suma de los numeros pares entre 97 y 1003 es: $suma");
}
