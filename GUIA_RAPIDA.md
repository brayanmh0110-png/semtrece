# 🎯 Guía Rápida de Desarrollo - Buscador de Universidades

## 📦 Dependencias Utilizadas

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0              # Para realizar solicitudes HTTP a la API
  cupertino_icons: ^1.0.8   # Iconos para iOS
```

---

## 🏢 Arquitectura del Proyecto

```
┌─────────────────────────────────────────────────────┐
│                   main.dart                         │
│        (Configuración de tema: Celeste/Azul)        │
└──────────────────────┬──────────────────────────────┘
                       │
        ┌──────────────┴──────────────┐
        │                             │
        ▼                             ▼
┌────────────────────┐     ┌─────────────────────┐
│  screens/          │     │  services/          │
│ usuarios_screen.   │────▶│ universidad_        │
│  dart              │     │  servicio.dart      │
│                    │     │                     │
│ - Gestión Estado   │     │ - Lógica HTTP       │
│ - Interfaz UI      │     │ - Filtrado          │
│ - Manejo de Clics  │     │ - Deserialización   │
└────────┬───────────┘     └──────────┬──────────┘
         │                            │
         │                            ▼
         │                  ┌─────────────────────┐
         │                  │  API MockAPI        │
         │                  │  (Endpoint de       │
         │                  │   universidades)    │
         │                  └─────────────────────┘
         │
         ▼
┌────────────────────┐
│  models/           │
│ universidad_model. │
│  dart              │
│                    │
│ - Estructura datos │
│ - Serialización    │
└────────────────────┘
```

---

## 🔗 Flujo de Comunicación

```
┌─────────────────────────────────────────────────────────────────┐
│ USUARIO INGRESA PAÍS Y PRESIONA BOTÓN "BUSCAR"                 │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
         ┌───────────────────────────────┐
         │  _procesarClickBotonBuscar()   │
         └────────────┬──────────────────┘
                      │
                      ▼
        ┌──────────────────────────────────────┐
        │ _realizarBusquedaUniversidades()     │
        │                                      │
        │ 1. Actualiza estado → "Cargando"    │
        │ 2. Realiza llamada HTTP             │
        │ 3. Deserializa JSON                 │
        │ 4. Filtra por país                  │
        │ 5. Actualiza estado → "Resultados"  │
        └────────┬─────────────────────────────┘
                 │
    ┌────────────┴────────────┐
    ▼                         ▼
┌──────────────┐    ┌──────────────────┐
│ ¿Tiene       │    │ ¿Error?          │
│ resultados?  │    │                  │
└──┬───────┬──┘    └──┬────────────────┘
   │       │          │
   SÍ      NO        SÍ
   │       │          │
   ▼       ▼          ▼
┌──────┐┌──┐    ┌──────────────┐
│Lista ││M │    │Mostrar error │
│mostr││e │    │              │
│     ││n │    └──────────────┘
│     ││s │
│     ││a │
│     ││j │
│     ││e │
│     │└──┘
└──────┘
```

---

## 🎨 Paleta de Colores Definida

```dart
// Colores Estáticos Constantes

Color: Blanco Principal
Código: #FFFFFF (Color(0xFFFFFFFF))
Uso: Fondo de pantalla, AppBar texto

Color: Celeste Azulado
Código: #4DB8E8 (Color(0xFF4DB8E8))
Uso: AppBar fondo, Botones, Iconos primarios

Color: Celeste Oscuro
Código: #2196F3 (Color(0xFF2196F3))
Uso: Bordes enfocados, Estados activos

Color: Gris Claro
Código: #F5F5F5 (Color(0xFFF5F5F5))
Uso: Fondos de tarjetas, Campos de texto

Color: Texto Oscuro
Código: #333333 (Color(0xFF333333))
Uso: Texto principal, Títulos
```

---

## 📋 Estados de la Interfaz

```
ESTADO INICIAL
├─ Pantalla muestra mensaje de bienvenida
├─ Campo de texto vacío
├─ Botón "Buscar" esperando entrada
└─ Icono de escuela decorativo

        │
        └─ Usuario ingresa país ──┐
                                   │
                                   ▼

ESTADO CARGANDO
├─ CircularProgressIndicator visible
├─ Texto: "Cargando universidades..."
├─ Campo deshabilitado
├─ Botón deshabilitado
└─ Duración: Mientras solicitud HTTP está en vuelo

        │
        └─ Respuesta recibida ──┐
                                 │
                                 ▼

ESTADO CON RESULTADOS
├─ Si hay coincidencias:
│  ├─ ListView de universidades
│  └─ Cada item: Card con nombre, país, web
│
└─ Si NO hay coincidencias:
   ├─ Icono search_off
   ├─ Mensaje "No se encontraron universidades"
   └─ Sugerencia: "Intenta con otro país"

        │ (o si ocurre error)
        │
        ▼

ESTADO ERROR
├─ Icono error_outline (rojo)
├─ Mensaje: "Error en la búsqueda"
├─ Detalles técnicos del error
└─ Usuario puede reintentar
```

---

## 🔐 Manejo Seguro de Datos

```dart
// Deserialización con manejo de nulos

UniversidadModel.desdeJson(json) {
  ✅ id: (json['id'] ?? '').toString()
     └─ Si es null, usa string vacío por defecto

  ✅ nombre: json['nombre'] as String? ?? 'Sin nombre'
     └─ Si es null o no existe, usa "Sin nombre"

  ✅ pais: json['pais'] as String? ?? 'Sin país'
     └─ Si es null o no existe, usa "Sin país"

  ✅ sitioWeb: json['sitioWeb'] as String? ?? 'Sin sitio web'
     └─ Si es null o no existe, usa "Sin sitio web"
}

// Resultado: NUNCA crashes por campos nulos
```

---

## 💡 Palabras Semánticas Utilizadas

```
CLASES
├─ UniversidadModel      (Claramente un modelo)
├─ UniversidadServicio   (Claramente un servicio)
├─ UsuariosScreen        (Claramente una pantalla)
└─ EstadoPantalla        (Enum del estado)

VARIABLES
├─ _controladorCampoTexto    (Controla campo de texto)
├─ _estadoPantalla           (Estado actual)
├─ _universidadesFiltradas   (Lista filtrada)
├─ _colorCelesteAzulado      (Color específico)
└─ _mensajeError             (Mensaje de error)

MÉTODOS
├─ _realizarBusquedaUniversidades()  (Ejecuta búsqueda)
├─ _procesarClickBotonBuscar()       (Procesa click)
├─ _construirCampoEntradaPais()      (Construye widget)
├─ _filtrarUniversidadesPorPais()    (Filtra datos)
└─ obtenerTodasLasUniversidades()    (Obtiene datos)

CONSTANTES
├─ _urlBaseAPI               (URL de API base)
├─ _tiempoEsperaMaximo       (Timeout en segundos)
└─ _colorFondoPrincipal      (Color background)
```

---

## 📝 Patrones de Comentarios

```dart
// COMENTARIO DE CLASE/FUNCIÓN
/// Clase encargada de realizar la comunicación HTTP
class UniversidadServicio { ... }

// COMENTARIO DE VARIABLE
/// Estado actual de la pantalla (inicial, cargando, etc)
EstadoPantalla _estadoPantalla = EstadoPantalla.inicial;

// COMENTARIO DE LÓGICA
try {
  /// Realiza una solicitud GET a la API con timeout
  final respuestaHTTP = await http.get(...);
} catch (excepcion) {
  /// Captura el error y actualiza el estado a "error"
  setState(() { ... });
}

// COMENTARIO INLINE PARA LÍNEAS COMPLEJAS
/// Convierte el id a string, usando valor por defecto si es nulo
id: (json['id'] ?? '').toString(),

// COMENTARIO DE BLOQUE PARA SECCIONES
/// Sección de búsqueda con padding
Padding(
  padding: const EdgeInsets.all(16),
  child: Column( ... )
)
```

---

## 🚀 Instrucciones de Compilación

### Para Desarrollo
```bash
flutter run                    # Ejecuta en dispositivo/emulador
flutter run -v                 # Modo verbose con detalles
flutter run --release          # Compilación optimizada
```

### Para Producción - Android
```bash
flutter build apk --release    # APK para distribución
flutter build appbundle --release  # AAB para Google Play
```

### Para Producción - iOS
```bash
flutter build ios --release    # Build para iOS
```

### Análisis y Calidad
```bash
flutter analyze                # Análisis de código
flutter test                   # Ejecutar pruebas unitarias
flutter format lib/            # Formatear código
```

---

## 🐛 Debugging

### Útil para Desarrollo
```bash
flutter logs                   # Ver logs en tiempo real
flutter attach                 # Adjuntar a proceso existente
flutter devices                # Listar dispositivos disponibles
flutter clean                  # Limpiar build
flutter pub get                # Obtener dependencias
```

---

## ✅ Checklist de Implementación

- [x] Modelo UniversidadModel con deserialización segura
- [x] Servicio UniversidadServicio con lógica HTTP aislada
- [x] Pantalla UsuariosScreen con gestión de estado
- [x] Estados: Inicial, Cargando, Resultados, Error
- [x] Interfaz con TextField, Button, ListView, CircularProgressIndicator
- [x] Colores: Blanco y celeste/azul
- [x] Palabras semánticas en todo el código
- [x] Comentarios explicativos en cada sección
- [x] Manejo de errores y excepciones
- [x] Búsqueda insensible a mayúsculas
- [x] Análisis de código sin errores (flutter analyze)
- [x] Documentación completa

---

**Proyecto completado exitosamente ✨**
