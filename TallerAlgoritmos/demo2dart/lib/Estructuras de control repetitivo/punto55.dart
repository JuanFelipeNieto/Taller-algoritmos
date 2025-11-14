void main() {

  double suma = 0.0;
  int k = 0;

  while (true) {
    int siguiente = k + 1;
    double termino = (siguiente * siguiente + 1) / siguiente; 
    if (suma + termino > 1000.0) break; 
    suma += termino; 
    k = siguiente;   
  }

  
  print("Número de términos que se pueden sumar sin exceder 1000: $k");
  print("Suma con $k términos: ${suma.toStringAsFixed(12)}");

  int siguienteK = k + 1;
  double terminoSiguiente = (siguienteK * siguienteK + 1) / siguienteK;
  double sumaSiAgrega = suma + terminoSiguiente;
  print("Siguiente término (k=$siguienteK): ${terminoSiguiente.toStringAsFixed(12)}");
  print("Suma si se añadiera el siguiente término: ${sumaSiAgrega.toStringAsFixed(12)}");
}
