import 'dart:io';

void main() {
  print("Ingrese el numero de autores:");
  int numAutores = int.parse(stdin.readLineSync()!);

  int totalLibros = 0;
  int librosCienciaFiccion = 0;
  int librosRomance = 0;
  String autorMasLibros = "";
  int maxLibros = 0;

  for (int i = 1; i <= numAutores; i++) {
    print("\nAutor $i");
    stdout.write("Apellido: ");
    String apellido = stdin.readLineSync()!;

    stdout.write("Cantidad de libros escritos: ");
    int cantidadLibros = int.parse(stdin.readLineSync()!);
    totalLibros += cantidadLibros;

    int totalPaginas = 0;
    int mayorPaginas = 0;
    String codigoMayor = "";

    for (int j = 1; j <= cantidadLibros; j++) {
      print("\nLibro $j");
      stdout.write("Codigo: ");
      String codigo = stdin.readLineSync()!;

      stdout.write("Genero (1=Ciencia Ficcion, 2=Romance, 3=Accion, 4=Terror, 5=Novela, 6=Autoayuda, 7=Academico): ");
      int genero = int.parse(stdin.readLineSync()!);

      stdout.write("Numero de paginas: ");
      int paginas = int.parse(stdin.readLineSync()!);
      totalPaginas += paginas;

      if (paginas > mayorPaginas) {
        mayorPaginas = paginas;
        codigoMayor = codigo;
      }

      if (genero == 1) librosCienciaFiccion++;
      if (genero == 2) librosRomance++;
    }

    if (cantidadLibros > maxLibros) {
      maxLibros = cantidadLibros;
      autorMasLibros = apellido;
    }

    print("\nAutor: $apellido");
    print("Total de paginas escritas: $totalPaginas");
    print("Libro con mas paginas: $codigoMayor ($mayorPaginas paginas)");
  }

  double porcentajeCF = totalLibros > 0 ? (librosCienciaFiccion / totalLibros) * 100 : 0;

  print("\n=== Resultados Generales ===");
  print("Porcentaje de libros de ciencia ficcion: ${porcentajeCF.toStringAsFixed(2)}%");
  print("Cantidad de libros de ciencia ficcion: $librosCienciaFiccion");
  print("Cantidad de libros de romance: $librosRomance");
  print("Autor con mayor cantidad de libros: $autorMasLibros ($maxLibros libros)");
}
