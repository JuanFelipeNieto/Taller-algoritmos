import 'dart:io';

void main() {
  int numDias = 0; 
  int errores = 0; 
  double sumaMax = 0;
  double sumaMin = 0;

  while (true) {
    print("Ingrese temperatura maxima: ");
    double maxTemp = double.parse(stdin.readLineSync()!);

    print("Ingrese temperatura minima: ");
    double minTemp = double.parse(stdin.readLineSync()!);

    if (maxTemp == 0 && minTemp == 0) {
      break;
    }

    numDias++;

    sumaMax += maxTemp;
    sumaMin += minTemp;

    if (maxTemp < 14 || maxTemp > 30 || minTemp < 14 || minTemp > 30) {
      errores++;
    }
  }

  if (numDias > 0) {
    double mediaMax = sumaMax / numDias;
    double mediaMin = sumaMin / numDias;
    double porcentajeErrores = (errores / (numDias * 2)) * 100; 

    print("\nNúmero de dias ingresados: $numDias");
    print("Media de temperatura maxima: ${mediaMax.toStringAsFixed(2)} °C");
    print("Media de temperatura minima: ${mediaMin.toStringAsFixed(2)} °C");
    print("Numero de errores ingresados: $errores");
    print("Porcentaje de errores: ${porcentajeErrores.toStringAsFixed(2)}%");
  } else {
    print("No se ingresaron datos de temperatura.");
  }
}
