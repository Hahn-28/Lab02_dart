class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  // Constructor principal
  BicicletaSmart({
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.tieneGPS,
    required this.tieneMonitorRitmo,
  });

  // Constructor nombrado: basica
  BicicletaSmart.basica({
    required this.marca,
    required this.modelo,
    required this.anio,
  })  : tieneGPS = false,
        tieneMonitorRitmo = false;

  // Constructor nombrado: premium
  BicicletaSmart.premium({
    required this.marca,
    required this.modelo,
    required this.anio,
  })  : tieneGPS = true,
        tieneMonitorRitmo = true;

  // Metodo para imprimir la descripción
  void descripcion() {
    print('Bicicleta $marca $modelo ($anio) | GPS: $tieneGPS | Monitor ritmo: $tieneMonitorRitmo');
  }
}

void main() {
  final biciBasica = BicicletaSmart.basica(
    marca: 'BMC',
    modelo: 'Urbana',
    anio: 2022,
  );
  biciBasica.descripcion();

  final biciPremium = BicicletaSmart.premium(
    marca: 'Orbea',
    modelo: 'Plegables',
    anio: 2014,
  );
  biciPremium.descripcion();

}