import 'package:flutter/material.dart';
import 'screens/usuarios_screen.dart';

void main() {
  runApp(const MyApp());
}

/// Aplicación principal del Buscador Global de Universidades
/// Configura el tema con colores celeste/azul y blanco
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override//
  Widget build(BuildContext context) {
    return MaterialApp(
      /// Título de la aplicación
      title: 'Buscador Global de Universidades',

      /// Configuración del tema visual con colores personalizados
      theme: ThemeData(
        /// Color primario: celeste azulado
        primaryColor: const Color(0xFF4DB8E8),

        /// Esquema de colores basado en color primario
        colorScheme: ColorScheme.fromSeed(
          /// Semilla de color celeste azulado
          seedColor: const Color(0xFF4DB8E8),
          brightness: Brightness.light,
        ),

        /// Utiliza Material Design 3
        useMaterial3: true,

        /// Configuración de AppBar
        appBarTheme: const AppBarTheme(
          /// Color de fondo celeste azulado
          backgroundColor: Color(0xFF4DB8E8),
          /// Color del texto blanco
          foregroundColor: Colors.white,
          elevation: 2,
        ),

        /// Configuración de botones elevados
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            /// Color de fondo del botón: celeste azulado
            backgroundColor: const Color(0xFF4DB8E8),
            /// Color del texto: blanco
            foregroundColor: Colors.white,
          ),
        ),
      ),

      /// Pantalla de inicio
      home: const UsuariosScreen(),
    );
  }
}
