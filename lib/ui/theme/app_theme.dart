import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0F2618); // Verde oscuro superior (Appbar)
  static const Color accentColor = Color(0xFF28A745);  // Verde vibrante (botones/selecciones)
  static const Color backgroundColor = Color(0xFFF8F9FA); // Fondo gris muy claro
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF1F2937);

  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: accentColor,
        surface: backgroundColor,
        onSurface: textDark,
      ),
      scaffoldBackgroundColor: backgroundColor,
      useMaterial3: true,
      
      // Top AppBar oscura (como en la imagen 1, 2 y 3)
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),

      // Botones negros redondeados (Ej: Entrar en la porra / Guardar pronósticos)
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),

      // Inputs de la pantalla de bienvenida
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        labelStyle: const TextStyle(color: Colors.black54, fontSize: 14, fontWeight: FontWeight.bold),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black, width: 2),
        ),
      ),

      // Tarjetas (Equipos y partidos)
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Bottom Navigation Bar (Blanca con iconos verdes)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Colors.transparent, // No burbuja detrás, solo cambia de color
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 12);
          }
          return const TextStyle(color: Colors.black54, fontSize: 12);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: accentColor, size: 26);
          }
          return const IconThemeData(color: Colors.black54, size: 24);
        }),
      ),
    );
  }
}
