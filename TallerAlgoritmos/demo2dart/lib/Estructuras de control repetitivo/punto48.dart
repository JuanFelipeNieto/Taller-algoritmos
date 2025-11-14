import 'dart:io';

void main(List<String> args) {

  print("Tabla 1: de 28°F a 54°F en intervalos de 1°F");
  imprimirTabla(28, 54, 1);

  print("\nTabla 2: de 450°F a 950°F en intervalos de 50°F");
  imprimirTabla(450, 950, 50);

  print("\nTabla 3: de -50°F a 250°F en intervalos de 10°F");
  imprimirTabla(-50, 250, 10);
}

void imprimirTabla(int inicio, int fin, int paso) {

  print("Fahrenheit\tCelsius\t\tKelvin\t\tRankine");


  for (int F = inicio; F <= fin; F += paso) {
    double C = 5 * (F - 32) / 9; 
    double K = C + 273.15;      
    double R = F + 459.67;      

    print("$F\t\t${C.toStringAsFixed(2)}\t\t${K.toStringAsFixed(2)}\t\t${R.toStringAsFixed(2)}");
  }
}
