import 'dart:io';

void main(List<String> args) {
  double largo = 4.0;
  double ancho = 1.5;

  double consumoPieza = 0.5;

  double areaLamina = largo * ancho;

  int piezas = areaLamina ~/ consumoPieza; 

  
  double desperdicio = areaLamina % consumoPieza; 

  
  print("Con una lamina se pueden fabricar $piezas piezas.");
  print("El desperdicio de material es de $desperdicio metros cuadrados.");
}
