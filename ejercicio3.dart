// Clase abstracta
abstract class Trabajador {
  String nombre;
  double salarioMensual;

  Trabajador({
    required this.nombre,
    required this.salarioMensual,
  });

  // Metodo abstracto
  double calcularBonificacion();

  // Metodo para mostrar datos
  void mostrarDatos() {
    print('Nombre: $nombre | Salario: $salarioMensual');
  }
}

// Subclase AdministradorSistemas
class AdministradorSistemas extends Trabajador {
  AdministradorSistemas({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.18;
  }
}

// Subclase TecnicoSoporte
class TecnicoSoporte extends Trabajador {
  TecnicoSoporte({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.10;
  }
}

void main() {
  final admin = AdministradorSistemas(nombre: 'Hanmer', salarioMensual: 3500);
  final tecnico = TecnicoSoporte(nombre: 'Hector', salarioMensual: 2500);

  List<Trabajador> personal = [admin, tecnico];

  for (var trabajador in personal) {
    trabajador.mostrarDatos();
    print('Bonificación: ${trabajador.calcularBonificacion()}');
    print('---');
  }
}