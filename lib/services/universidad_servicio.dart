import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/universidad_model.dart';

/// Clase encargada de realizar la comunicación HTTP con la API de universidades
/// Proporciona métodos para consultar, filtrar y procesar datos de universidades
class UniversidadServicio {
  /// URL base de la API que proporciona la información de universidades
  static const String _urlBaseAPI =
      'https://69de35cc410caa3d47bac8e0.mockapi.io/usuarios';

  /// Tiempo máximo de espera para una solicitud HTTP (en segundos)
  static const int _tiempoEsperaMaximo = 30;

  //metodo asyncronico que obtine los datos de la api y los convierte a una lista de objetos universidadmodel
  Future<List<UniversidadModel>> obtenerTodasLasUniversidades() async {
    try {
      final respuestaHTTP = await http.get(
        Uri.parse(_urlBaseAPI),
      ).timeout(
        const Duration(seconds: _tiempoEsperaMaximo),
        onTimeout: () => throw Exception('Tiempo de espera agotado'),
      );

      /// Verifica que la respuesta sea exitosa (código 200)
      if (respuestaHTTP.statusCode == 200) {
        /// Decodifica el JSON de la respuesta
        final List<dynamic> datosDecodificados = json.decode(respuestaHTTP.body);

        /// Convierte cada elemento JSON a un objeto UniversidadModel
        return datosDecodificados
            .map((elemento) =>
                UniversidadModel.desdeJson(elemento as Map<String, dynamic>))
            .toList();
      } else {
        /// Lanza una excepción si la respuesta no fue exitosa
        throw Exception(
            'Error al obtener universidades. Código: ${respuestaHTTP.statusCode}');
      }
    } catch (excepcion) {
      /// Captura y relanza la excepción con contexto adicional
      throw Exception('Error de comunicación: $excepcion');
    }
  }

  /// Método que filtra un listado de universidades por país
  /// Recibe una lista de universidades y el país a filtrar
  /// Retorna una lista filtrada con coincidencias (búsqueda insensible a mayúsculas)
  List<UniversidadModel> filtrarUniversidadesPorPais(
    List<UniversidadModel> universidades,
    String paisFiltro,
  ) {
    /// Si el filtro está vacío, retorna la lista completa
    if (paisFiltro.trim().isEmpty) {
      return universidades;
    }

    /// Convierte el filtro a minúsculas para búsqueda insensible a mayúsculas
    final paisFiltroMinusculas = paisFiltro.toLowerCase().trim();

    /// Filtra la lista comparando el país de cada universidad (campo: country)
    return universidades
        .where((universidad) =>
            universidad.country.toLowerCase().contains(paisFiltroMinusculas))
        .toList();
  }
}
