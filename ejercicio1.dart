// Clase base Dron
class Dron {
  String id;
  String nombre;
  double capacidadCargaKg;
  int autonomiaMin;

  // Constructor
  Dron({
    required this.id,
    required this.nombre,
    required this.capacidadCargaKg,
    required this.autonomiaMin,
  });

  // Metodo que muestra las fichas
  void mostrarFicha() {
    print('ID: $id, Nombre: $nombre, Carga: ${capacidadCargaKg}kg, Autonomía: ${autonomiaMin}min');
  }
}

// Subclase que hereda
class DronMaritimo extends Dron {
  double resistenciaCorrosion;

  // Constructor que inicializa también la clase padre
  DronMaritimo({
    required String id,
    required String nombre,
    required double capacidadCargaKg,
    required int autonomiaMin,
    required this.resistenciaCorrosion,
  }) : super(
          id: id,
          nombre: nombre,
          capacidadCargaKg: capacidadCargaKg,
          autonomiaMin: autonomiaMin,
        );

  // Sobrescribir mostrarFicha para incluir resistenciaCorrosion
  @override
  void mostrarFicha() {
    print('ID: $id, Nombre: $nombre, Carga: ${capacidadCargaKg}kg, Autonomía: ${autonomiaMin}min, '
        'Resistencia a corrosión: ${resistenciaCorrosion}');
  }
}

void main() {
  final dron1 = Dron(id: 'D0001', nombre: 'Repartidor.1', capacidadCargaKg: 5.0, autonomiaMin: 60);
  dron1.mostrarFicha();

  final dronMaritimo = DronMaritimo(
    id: 'HC001',
    nombre: 'Phantom',
    capacidadCargaKg: 8.0,
    autonomiaMin: 90,
    resistenciaCorrosion: 7.5,
  );
  dronMaritimo.mostrarFicha();
}