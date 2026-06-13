/// Modelo de datos que representa la estructura de una Universidad
/// obtenida desde la API de mockapi
class UniversidadModel {
  /// Identificador único de la universidad
  final String id;

  /// Nombre de la universidad
  final String nombre;

  /// País donde se encuentra ubicada la universidad (campo: country en API)
  final String country;

  /// Sitio web oficial de la universidad (campo: website en API)
  final String website;

  /// Constructor de la clase UniversidadModel con todos los parámetros requeridos
  UniversidadModel({
    required this.id,
    required this.nombre,
    required this.country,
    required this.website,
  });

  /// Método factory que convierte un JSON en un objeto UniversidadModel
  /// Maneja campos nulos y proporciona valores por defecto para mayor seguridad
  /// Nota: Los campos de la API son: id, nombre, country, website
  factory UniversidadModel.desdeJson(Map<String, dynamic> json) {
    return UniversidadModel(
      /// Convierte el id a string, usando valor por defecto si es nulo
      id: (json['id'] ?? '').toString(),

      /// Extrae el nombre de la universidad, maneja nulos con string vacío
      nombre: json['nombre'] as String? ?? 'Sin nombre',

      /// Extrae el país de la universidad del campo 'country', maneja nulos
      country: json['country'] as String? ?? 'Sin país',

      /// Extrae el sitio web de la universidad del campo 'website', maneja nulos
      website: json['website'] as String? ?? 'Sin sitio web',
    );
  }

  /// Método que convierte el objeto UniversidadModel a un mapa JSON
  /// Útil para serialización de datos
  Map<String, dynamic> aJson() {
    return {
      'id': id,
      'nombre': nombre,
      'country': country,
      'website': website,
    };
  }

  /// Método que retorna una representación en string del objeto para debugging
  @override
  String toString() =>
      'UniversidadModel(id: $id, nombre: $nombre, country: $country, website: $website)';
}
