import 'dart:io';

void main() {
  double suma = 0.0;      
  double termino = 1.0;   
  int contador = 0;       

  while (suma + termino <= 1.99) {
    suma += termino;       
    contador++;           
    termino /= 2;         
  }

  print("Numero de terminos necesarios: $contador");
  print("Valor aproximado de la suma: ${suma.toStringAsFixed(6)}");
}
