int sumaDivisores(int n) {
  int suma = 0;
  for (int i = 1; i <= n ~/ 2; i++) {
    if (n % i == 0) {
      suma += i;
    }
  }
  return suma;
}

void main() {
  int contador = 0; 
  int limite = 10000; 
  List<List<int>> paresAmigos = [];

  for (int a = 2; a < limite; a++) {
    int b = sumaDivisores(a);

    if (b > a && b < limite) { 
      if (sumaDivisores(b) == a) {
        paresAmigos.add([a, b]);
        contador++;
      }
    }

    if (contador >= 4) break; 
  }

  print("Primeros pares de numeros amigos:");
  for (var par in paresAmigos) {
    print("${par[0]} y ${par[1]}");
  }
}
