import 'dart:io';

void main(List<String> args) {

double chelinPeseta = 956.871 / 100;
double dracmaPeseta = 88.607 / 100;
double francoFrPeseta = 20.110;
double dolarPeseta = 122.499;
double liraPeseta = 9.289 / 100;

print("Ingrese cantidad en chelines austriacos: ");
double chelines = double.parse(stdin.readLineSync()!);
double pesetasDesdeChelines = chelines * chelinPeseta;
print("Equivalente en pesetas: $pesetasDesdeChelines");

print("\nIngrese cantidad en dracmas griegos: ");
double dracmas = double.parse(stdin.readLineSync()!);
double pesetasDesdeDracmas = dracmas * dracmaPeseta;
double francosFranceses = pesetasDesdeDracmas / francoFrPeseta;
print("Equivalente en francos franceses: $francosFranceses");

print("\nIngrese cantidad en pesetas: ");
double pesetas = double.parse(stdin.readLineSync()!);
double dolares = pesetas / dolarPeseta;
double liras = pesetas / liraPeseta;
print("Equivalente en dolares: $dolares");
print("Equivalente en liras italianas: $liras");
}
