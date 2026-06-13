import 'package:flutter/material.dart';
import '../models/universidad_model.dart';
import '../services/universidad_servicio.dart';

/// Estados posibles de la interfaz de búsqueda de universidades
enum EstadoPantalla {
  /// Estado inicial: esperando que el usuario ingrese un país para filtrar
  inicial,

  /// Estado de carga: la solicitud HTTP está siendo procesada
  cargando,

  /// Estado de resultados: los datos fueron obtenidos exitosamente
  conResultados,

  /// Estado de error: ocurrió un problema durante la comunicación
  error,
}

/// Pantalla principal que permite filtrar y visualizar universidades
/// Implementa gestión de estado para manejar los diferentes escenarios de uso
class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

/// Estado asociado a la pantalla de usuarios
/// Maneja la lógica de negocio, comunicación HTTP y actualización de UI
class _UsuariosScreenState extends State<UsuariosScreen> {
  /// Instancia del servicio que realiza las llamadas HTTP a la API
  final UniversidadServicio _servicio = UniversidadServicio();

  /// Controlador del campo de texto para capturar el país ingresado por el usuario
  final TextEditingController _controladorCampoTexto = TextEditingController();

  /// Estado actual de la pantalla (inicial, cargando, con resultados, error)
  EstadoPantalla _estadoPantalla = EstadoPantalla.inicial;

  /// Lista filtrada de universidades que se mostrará en la interfaz
  List<UniversidadModel> _universidadesFiltradas = [];

  /// Mensaje de error a mostrar cuando algo falla
  String _mensajeError = '';

  /// Colores personalizados para la interfaz
  /// Color de fondo principal: blanco puro
  static const Color _colorFondoPrincipal = Color(0xFFFFFFFF);

  /// Color celeste azulado para elementos interactivos
  static const Color _colorCelesteAzulado = Color(0xFF4DB8E8);

  /// Color celeste más oscuro para estados activos
  static const Color _colorCelesteOscuro = Color(0xFF2196F3);

  /// Color gris claro para separadores y fondos secundarios
  static const Color _colorGrisClaro = Color(0xFFF5F5F5);

  /// Color de texto oscuro para mejor contraste
  static const Color _colorTextoOscuro = Color(0xFF333333);

  @override
  void initState() {
    super.initState();
    /// Se agregará lógica de inicialización si es necesaria en el futuro
  }

  @override
  void dispose() {
    /// Libera los recursos del controlador de texto cuando la pantalla se destruye
    _controladorCampoTexto.dispose();
    super.dispose();
  }

  /// Método asíncrono que maneja la búsqueda de universidades por país
  /// Realiza la llamada HTTP, actualiza el estado y maneja errores
  Future<void> _realizarBusquedaUniversidades(String paisBuscado) async {
    /// Actualiza el estado a "cargando" para mostrar indicador de progreso
    setState(() {
      _estadoPantalla = EstadoPantalla.cargando;
      _mensajeError = '';
    });

    try {
      /// Obtiene la lista completa de universidades desde la API
      final List<UniversidadModel> universidadesObtenidas =
          await _servicio.obtenerTodasLasUniversidades();

      /// Filtra las universidades según el país ingresado por el usuario
      _universidadesFiltradas =
          _servicio.filtrarUniversidadesPorPais(universidadesObtenidas, paisBuscado);

      /// Actualiza el estado a "con resultados"
      setState(() {
        _estadoPantalla = EstadoPantalla.conResultados;
      });
    } catch (excepcion) {
      /// Captura el error y actualiza el estado a "error"
      setState(() {
        _estadoPantalla = EstadoPantalla.error;
        _mensajeError = 'Error: ${excepcion.toString()}';
      });
    }
  }

  /// Método que maneja el evento del botón de búsqueda
  /// Obtiene el texto del campo y realiza la búsqueda
  void _procesarClickBotonBuscar() {
    /// Obtiene el texto ingresado en el campo de búsqueda
    final String paisIngresado = _controladorCampoTexto.text;

    /// Realiza la búsqueda de universidades
    _realizarBusquedaUniversidades(paisIngresado);
  }

  /// Método que construye el campo de texto para ingresar el país
  /// Retorna un TextField con estilo personalizado
  Widget _construirCampoEntradaPais() {
    return TextField(
      /// Asigna el controlador para acceder al texto ingresado
      controller: _controladorCampoTexto,

      /// Personalización de la decoración del campo
      decoration: InputDecoration(
        /// Texto de sugerencia mostrado cuando el campo está vacío
        hintText: 'Ingresa el país a buscar (ej: Colombia, España)',

        /// Color del texto de sugerencia
        hintStyle: const TextStyle(color: Color(0xFFAAAAAA)),

        /// Texto etiqueta del campo
        labelText: 'País',

        /// Estilo de la etiqueta
        labelStyle: const TextStyle(
          color: _colorCelesteAzulado,
          fontWeight: FontWeight.w600,
        ),

        /// Borde cuando el campo está enfocado
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _colorCelesteOscuro,
            width: 2,
          ),
        ),

        /// Borde cuando el campo no está enfocado
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _colorCelesteAzulado,
            width: 1.5,
          ),
        ),

        /// Color de fondo del campo
        filled: true,
        fillColor: _colorGrisClaro,

        /// Espaciado interior del campo
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        /// Icono al inicio del campo
        prefixIcon: const Icon(
          Icons.public,
          color: _colorCelesteAzulado,
        ),
      ),

      /// Estilo del texto ingresado
      style: const TextStyle(
        color: _colorTextoOscuro,
        fontSize: 16,
      ),
    );
  }

  /// Método que construye el botón de búsqueda
  /// Retorna un ElevatedButton con estilo personalizado
  Widget _construirBotonBuscar() {
    return ElevatedButton(
      /// Evento al presionar el botón
      onPressed: _procesarClickBotonBuscar,

      /// Estilo personalizado del botón
      style: ElevatedButton.styleFrom(
        /// Color de fondo del botón
        backgroundColor: _colorCelesteAzulado,

        /// Color de primer plano cuando se presiona
        foregroundColor: _colorFondoPrincipal,

        /// Espaciado interior del botón
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 14,
        ),

        /// Radio de esquinas redondeadas
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        /// Elevación del botón
        elevation: 4,
      ),

      /// Icono y texto del botón
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search),
          SizedBox(width: 8),
          Text(
            'Buscar',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  /// Método que construye el indicador de carga (circular progress)
  /// Se muestra mientras se realiza la solicitud HTTP
  Widget _construirIndicadorCarga() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Indicador circular de progreso
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(_colorCelesteAzulado),
            strokeWidth: 4,
          ),

          /// Espaciado vertical
          const SizedBox(height: 16),

          /// Texto informativo
          const Text(
            'Cargando universidades...',
            style: TextStyle(
              color: _colorTextoOscuro,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Método que construye el mensaje cuando no hay resultados
  /// Se muestra cuando la búsqueda no encontró coincidencias
  Widget _construirMensajeSinResultados() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Icono representativo
          Icon(
            Icons.search_off,
            size: 64,
            color: _colorCelesteAzulado.withValues(alpha: 0.5),
          ),

          /// Espaciado vertical
          const SizedBox(height: 16),

          /// Mensaje principal
          const Text(
            'No se encontraron universidades',
            style: TextStyle(
              color: _colorTextoOscuro,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          /// Espaciado vertical
          const SizedBox(height: 8),

          /// Mensaje secundario
          Text(
            'Intenta con otro país',
            style: TextStyle(
              color: _colorTextoOscuro.withValues(alpha: 0.6),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Método que construye el mensaje de error
  /// Se muestra cuando ocurre un problema con la solicitud HTTP
  Widget _construirMensajeError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Icono de error
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),

          /// Espaciado vertical
          const SizedBox(height: 16),

          /// Mensaje de error
          const Text(
            'Error en la búsqueda',
            style: TextStyle(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          /// Espaciado vertical
          const SizedBox(height: 8),

          /// Detalles del error
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              _mensajeError,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _colorTextoOscuro.withValues(alpha: 0.6),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Método que construye la tarjeta de una universidad
  /// Recibe el objeto UniversidadModel y retorna un Card personalizado
  Widget _construirTarjetaUniversidad(UniversidadModel universidad) {
    return Card(
      /// Margen alrededor de la tarjeta
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      /// Elevación para crear efecto de sombra
      elevation: 2,

      /// Color de fondo de la tarjeta
      color: _colorGrisClaro,

      /// Radio de esquinas redondeadas
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      /// Contenido interno de la tarjeta
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Nombre de la universidad
            Text(
              universidad.nombre,
              style: const TextStyle(
                color: _colorTextoOscuro,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            /// Espaciado vertical
            const SizedBox(height: 8),

            /// Fila con país
            Row(
              children: [
                /// Icono de ubicación
                const Icon(
                  Icons.location_on,
                  size: 14,
                  color: _colorCelesteAzulado,
                ),

                /// Espaciado horizontal
                const SizedBox(width: 4),

                /// Texto del país (campo: country de la API)
                Expanded(
                  child: Text(
                    'País: ${universidad.country}',
                    style: const TextStyle(
                      color: _colorTextoOscuro,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            /// Espaciado vertical
            const SizedBox(height: 6),

            /// Fila con sitio web
            Row(
              children: [
                /// Icono de web
                const Icon(
                  Icons.link,
                  size: 14,
                  color: _colorCelesteAzulado,
                ),

                /// Espaciado horizontal
                const SizedBox(width: 4),

                /// Texto del sitio web (campo: website de la API)
                Expanded(
                  child: Text(
                    'Web: ${universidad.website}',
                    style: const TextStyle(
                      color: _colorCelesteAzulado,
                      fontSize: 11,
                      decoration: TextDecoration.underline,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Método que construye la lista de universidades filtradas
  /// Retorna un ListView con todas las universidades que coinciden con la búsqueda
  Widget _construirListadoUniversidades() {
    return ListView.builder(
      /// Cantidad de elementos en la lista
      itemCount: _universidadesFiltradas.length,

      /// Constructor de cada elemento
      itemBuilder: (contexto, indice) {
        /// Obtiene la universidad en la posición actual
        final UniversidadModel universidadActual = _universidadesFiltradas[indice];

        /// Retorna la tarjeta de la universidad
        return _construirTarjetaUniversidad(universidadActual);
      },
    );
  }

  /// Método que construye el contenido principal basado en el estado actual
  /// Retorna diferentes widgets según _estadoPantalla
  Widget _construirContenidoPrincipal() {
    switch (_estadoPantalla) {
      /// Estado cargando: muestra indicador de progreso
      case EstadoPantalla.cargando:
        return _construirIndicadorCarga();

      /// Estado con resultados: muestra la lista o mensaje sin resultados
      case EstadoPantalla.conResultados:
        if (_universidadesFiltradas.isEmpty) {
          return _construirMensajeSinResultados();
        } else {
          return _construirListadoUniversidades();
        }

      /// Estado error: muestra mensaje de error
      case EstadoPantalla.error:
        return _construirMensajeError();

      /// Estado inicial: muestra mensaje de bienvenida
      case EstadoPantalla.inicial:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Icono de bienvenida
              Icon(
                Icons.school,
                size: 64,
                color: _colorCelesteAzulado.withValues(alpha: 0.5),
              ),

              /// Espaciado vertical
              const SizedBox(height: 16),

              /// Mensaje de bienvenida
              const Text(
                'Buscador Global de Universidades',
                style: TextStyle(
                  color: _colorTextoOscuro,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Espaciado vertical
              const SizedBox(height: 8),

              /// Instrucción
              Text(
                'Ingresa un país para buscar universidades',
                style: TextStyle(
                  color: _colorTextoOscuro.withValues(alpha: 0.6),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Color de fondo de la pantalla
      backgroundColor: _colorFondoPrincipal,

      /// Barra superior de la aplicación
      appBar: AppBar(
        /// Título de la barra
        title: const Text(
          'Universidades',
          style: TextStyle(
            color: _colorFondoPrincipal,
            fontWeight: FontWeight.bold,
          ),
        ),

        /// Color de fondo de la barra
        backgroundColor: _colorCelesteAzulado,

        /// Elevación de la barra
        elevation: 2,

        /// Icono de la barra
        leading: const Icon(
          Icons.school,
          color: _colorFondoPrincipal,
        ),
      ),

      /// Cuerpo principal de la pantalla
      body: Column(
        children: [
          /// Sección de búsqueda con padding
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                /// Campo de entrada para el país
                _construirCampoEntradaPais(),

                /// Espaciado vertical
                const SizedBox(height: 12),

                /// Botón de búsqueda
                SizedBox(
                  width: double.infinity,
                  child: _construirBotonBuscar(),
                ),
              ],
            ),
          ),

          /// Separador visual
          Container(
            height: 1,
            color: _colorCelesteAzulado.withValues(alpha: 0.3),
          ),

          /// Contenido principal que cambia según el estado
          Expanded(
            child: _construirContenidoPrincipal(),
          ),
        ],
      ),
    );
  }
}
