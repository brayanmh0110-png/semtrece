# 🌍 Buscador Global de Universidades - Flutter

> Aplicación Flutter que permite buscar universidades a nivel mundial mediante una API REST, con interfaz moderna en colores celeste y blanco.

![Flutter](https://img.shields.io/badge/Flutter-3.11-blue)
![Dart](https://img.shields.io/badge/Dart-3.11-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Completado-success)

---

## 🎯 Características Principales

✨ **Búsqueda Inteligente**: Filtra universidades por país (insensible a mayúsculas)  
🎨 **Interfaz Moderna**: Colores celeste/azul y blanco con Material Design 3  
📡 **Comunicación HTTP**: Integración con API MockAPI para datos reales  
⚙️ **Gestión de Estado**: Tres estados (Inicial, Cargando, Resultados/Error)  
🛡️ **Manejo Seguro**: Deserialización JSON con protección contra nulos  
📚 **Código Documentado**: Palabras semánticas y comentarios explicativos en cada línea  

---

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                      # Aplicación principal con tema configurado
├── models/
│   └── universidad_model.dart     # Modelo de datos con serialización
├── screens/
│   └── usuarios_screen.dart       # Pantalla principal con gestión de estado
└── services/
    └── universidad_servicio.dart  # Servicio HTTP aislado
```

---

## 🔄 Flujo de Uso

1. **Estado Inicial**: Usuario ve mensaje de bienvenida
2. **Entrada**: Usuario ingresa un país en el campo de búsqueda
3. **Búsqueda**: Al presionar "Buscar", la app realiza solicitud HTTP
4. **Carga**: Muestra CircularProgressIndicator mientras espera
5. **Resultados**: Muestra lista de universidades o "Sin resultados"
6. **Error**: Si hay problema, muestra mensaje descriptivo

---

## 🎨 Paleta de Colores

| Elemento | Color | Hex |
|----------|-------|-----|
| Fondo Principal | Blanco | `#FFFFFF` |
| Elementos Primarios | Celeste Azulado | `#4DB8E8` |
| Elementos Activos | Celeste Oscuro | `#2196F3` |
| Fondos Secundarios | Gris Claro | `#F5F5F5` |
| Texto Principal | Gris Oscuro | `#333333` |

---

## 🚀 Instalación y Ejecución

### Requisitos
- Flutter SDK 3.11+
- Dart SDK 3.11+
- Dispositivo o emulador

### Pasos

1. **Obtener dependencias**
   ```bash
   flutter pub get
   ```

2. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

3. **Compilar APK (Android)**
   ```bash
   flutter build apk --release
   ```

---

## 🧪 Validación de Funcionalidad

✅ **Búsqueda Exitosa**: Encuentra universidades por país  
✅ **Sin Resultados**: Muestra mensaje apropiado  
✅ **Insensible a Mayúsculas**: "ESPAÑA" = "españa"  
✅ **Manejo de Errores**: Muestra errores de forma clara  
✅ **Indicador de Carga**: CircularProgressIndicator visible  
✅ **Deserialización Segura**: Maneja nulos sin crashes  
✅ **Análisis de Código**: Sin warnings ni errores  

---

## 📚 Documentación

- 📖 **DOCUMENTACION.md**: Guía completa del proyecto
- 🚀 **GUIA_RAPIDA.md**: Resumen de arquitectura
- 🧪 **CASOS_DE_PRUEBA.md**: Escenarios de prueba

---

## ✨ Requisitos Cumplidos

| Requisito | Estado |
|-----------|--------|
| Arquitectura de Datos | ✅ |
| Gestión de Estado (3 estados) | ✅ |
| Comunicación Aislada | ✅ |
| Componentes Básicos Flutter | ✅ |
| Colores (Blanco + Celeste) | ✅ |
| Palabras Semánticas | ✅ |
| Comentarios Explicativos | ✅ |

---

**Desarrollado con ❤️ usando Flutter - Junio 2026**
