# 🌍 Buscador Global de Universidades

## 📋 Descripción del Proyecto

Aplicación Flutter que permite buscar universidades a nivel mundial mediante una API REST pública (MockAPI). La aplicación presenta una interfaz intuitiva con colores celeste/azul y blanco, permitiendo filtrar universidades por país y visualizar la información en una lista dinámica.

---

## 🎯 Objetivos Logrados

✅ **Arquitectura de Datos**: Modelo de datos con deserialización JSON segura y manejo de nulos  
✅ **Gestión de Estado**: Tres estados fundamentales (Inicial, Cargando, Resultados/Error)  
✅ **Comunicación Aislada**: Servicio HTTP dedicado independiente de la UI  
✅ **Interfaz Profesional**: Componentes Flutter con paleta de colores celeste y blanco  
✅ **Código Semántico**: Nombres significativos y comentarios explicativos en cada línea  

---

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                          # Punto de entrada con configuración de tema
├── models/
│   └── universidad_model.dart         # Modelo de datos con métodos de serialización
├── screens/
│   └── usuarios_screen.dart           # Pantalla principal con gestión de estado
└── services/
    └── universidad_servicio.dart      # Servicio que aísla la lógica HTTP
```

---

## 🏗️ Componentes Clave

### 1. **UniversidadModel** (`lib/models/universidad_model.dart`)

Clase que representa una universidad con los siguientes atributos:

```dart
- id: String                    // Identificador único
- nombre: String                // Nombre de la universidad
- pais: String                  // País de ubicación
- sitioWeb: String              // Sitio web oficial
```

**Características:**
- Constructor requerido con validación
- Método `desdeJson()`: Deserializa JSON con manejo de nulos
- Método `aJson()`: Serializa objeto a JSON
- Método `toString()`: Para debugging

### 2. **UniversidadServicio** (`lib/services/universidad_servicio.dart`)

Servicio que maneja toda la comunicación HTTP:

```dart
obtenerTodasLasUniversidades()  // Obtiene universidades desde la API
filtrarUniversidadesPorPais()   // Filtra por país (búsqueda insensible a mayúsculas)
```

**Características:**
- URL base: `https://69de35cc410caa3d47bac8e0.mockapi.io/usuarios`
- Timeout: 30 segundos
- Manejo de excepciones con mensajes descriptivos
- Lógica desacoplada de la interfaz

### 3. **UsuariosScreen** (`lib/screens/usuarios_screen.dart`)

Pantalla principal con gestión de estado:

**Estados Implementados:**
- `EstadoPantalla.inicial`: Mensaje de bienvenida
- `EstadoPantalla.cargando`: Indicador circular de progreso
- `EstadoPantalla.conResultados`: Lista de universidades o mensaje vacío
- `EstadoPantalla.error`: Mensaje de error con detalles

**Métodos Principales:**
- `_realizarBusquedaUniversidades()`: Orquesta la búsqueda
- `_procesarClickBotonBuscar()`: Maneja evento del botón
- `_construirCampoEntradaPais()`: Campo de entrada personalizado
- `_construirBotonBuscar()`: Botón con icono y estilo
- `_construirListadoUniversidades()`: ListView de resultados
- `_construirTarjetaUniversidad()`: Card individual de universidad

---

## 🎨 Paleta de Colores

| Color | Código | Uso |
|-------|--------|-----|
| **Blanco** | #FFFFFF | Fondo principal |
| **Celeste Azulado** | #4DB8E8 | Elementos interactivos primarios |
| **Celeste Oscuro** | #2196F3 | Estados activos/enfoque |
| **Gris Claro** | #F5F5F5 | Fondos secundarios |
| **Texto Oscuro** | #333333 | Textos principales |

---

## 🔄 Flujo de Datos

```
Usuario ingresa país
         ↓
Presiona botón "Buscar"
         ↓
_procesarClickBotonBuscar() se ejecuta
         ↓
_realizarBusquedaUniversidades() inicia
         ↓
Estado cambia a "Cargando" (CircularProgressIndicator visible)
         ↓
UniversidadServicio.obtenerTodasLasUniversidades() realiza HTTP GET
         ↓
JSON se deserializa usando UniversidadModel.desdeJson()
         ↓
Se filtran por país usando UniversidadServicio.filtrarUniversidadesPorPais()
         ↓
Estado cambia a "conResultados"
         ↓
ListView muestra universidades o mensaje "Sin resultados"
```

---

## 📝 Palabras Semánticas Utilizadas

### Nombres de Variables
- `_controladorCampoTexto`: Claramente indica que controla un campo de texto
- `_estadoPantalla`: Representa el estado actual de la interfaz
- `_universidadesFiltradas`: Lista de universidades después del filtrado
- `_colorCelesteAzulado`: Específico sobre el color utilizado

### Nombres de Métodos
- `_realizarBusquedaUniversidades()`: Verbo "realizar" indica acción
- `_procesarClickBotonBuscar()`: "procesar click" es descriptivo
- `_construirCampoEntradaPais()`: "construir" indica que retorna un Widget
- `_obtenerTodasLasUniversidades()`: Deja claro que obtiene TODAS

### Nombres de Clases
- `UniversidadModel`: Claramente un modelo de datos
- `UniversidadServicio`: Claramente un servicio que encapsula lógica
- `UsuariosScreen`: Claramente una pantalla de Flutter

---

## 💬 Comentarios en el Código

**Niveles de Comentarios Implementados:**

1. **Comentarios de Clase/Función**: Explican qué hace el componente
   ```dart
   /// Clase encargada de realizar la comunicación HTTP con la API de universidades
   ```

2. **Comentarios de Variable**: Explican el propósito de cada variable
   ```dart
   /// Color de fondo principal: blanco puro
   static const Color _colorFondoPrincipal = Color(0xFFFFFFFF);
   ```

3. **Comentarios Inline**: Explican líneas complejas
   ```dart
   /// Convierte el id a string, usando valor por defecto si es nulo
   id: (json['id'] ?? '').toString(),
   ```

4. **Comentarios de Lógica**: Explican el flujo del código
   ```dart
   /// Si el filtro está vacío, retorna la lista completa
   if (paisFiltro.trim().isEmpty) {
   ```

---

## 🚀 Cómo Ejecutar la Aplicación

### Requisitos Previos
- Flutter SDK instalado (3.11.1+)
- Dart SDK (incluido con Flutter)
- Editor: VS Code o Android Studio

### Pasos para Ejecutar

1. **Navegar al directorio del proyecto:**
   ```bash
   cd semdocepract
   ```

2. **Obtener dependencias:**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

4. **Compilar APK (Android):**
   ```bash
   flutter build apk --release
   ```

5. **Compilar para iOS:**
   ```bash
   flutter build ios --release
   ```

---

## 🧪 Testing Manual

### Caso de Prueba 1: Búsqueda Exitosa
1. Abrir la aplicación
2. Ingresar "Colombia" en el campo de búsqueda
3. Presionar botón "Buscar"
4. **Resultado esperado**: Lista de universidades de Colombia

### Caso de Prueba 2: Búsqueda Sin Resultados
1. Ingresar "XYZPais123" (país no existente)
2. Presionar botón "Buscar"
3. **Resultado esperado**: Mensaje "No se encontraron universidades"

### Caso de Prueba 3: Búsqueda Insensible a Mayúsculas
1. Ingresar "ESPAÑA" (todo mayúsculas)
2. Presionar botón "Buscar"
3. **Resultado esperado**: Universidades de España se muestran correctamente

### Caso de Prueba 4: Estado de Carga
1. Ingresar cualquier país
2. Presionar botón "Buscar"
3. **Resultado esperado**: CircularProgressIndicator visible temporalmente

---

## 🔍 Detalles Técnicos

### Manejo de Nulos
```dart
/// La deserialización maneja campos nulos de forma segura
nombre: json['nombre'] as String? ?? 'Sin nombre',
```

### Gestión de Estado sin StateManagement
Se utiliza `setState()` simple sin dependencias externas para la gestión de estado.

### Comunicación Asíncrona
```dart
/// Método async que espera la respuesta HTTP
Future<void> _realizarBusquedaUniversidades(String paisBuscado) async {
```

### Manejo de Errores
```dart
try {
  // Lógica de obtención de datos
} catch (excepcion) {
  setState(() {
    _estadoPantalla = EstadoPantalla.error;
    _mensajeError = 'Error: ${excepcion.toString()}';
  });
}
```

---

## 📌 Requisitos del Proyecto (Cumplidos)

- ✅ Arquitectura de Datos: Modelo con deserialización JSON segura
- ✅ Gestión de Estado: 3 estados (Inicial, Cargando, Resultados)
- ✅ Comunicación Aislada: Lógica HTTP en servicio dedicado
- ✅ Componentes Básicos: TextField, Button, ListView, CircularProgressIndicator
- ✅ Colores: Blanco y celeste casi azul
- ✅ Palabras Semánticas: Todos los nombres son descriptivos
- ✅ Comentarios Explicativos: Cada sección tiene comentarios claros

---

## 🛠️ Troubleshooting

### Error: "Tiempo de espera agotado"
**Solución**: Verificar conexión a internet y que la API esté disponible

### Error: "No se encuentra el paquete http"
**Solución**: Ejecutar `flutter pub get`

### La lista está vacía sin mensaje
**Solución**: Verificar la ortografía del país ingresado

---

## 📚 Recursos Adicionales

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [HTTP Package](https://pub.dev/packages/http)
- [MockAPI Documentation](https://mockapi.io/)

---

## 👨‍💻 Autor

Desarrollado como parte del curso de Desarrollo Móvil - Ciclo 9 2026-1 (UPN)

---

**Última actualización:** Junio 2026
