import 'package:flutter/material.dart';

// Colores sacados del proyecto porra_dam_android.
const verde = Color(0xFF16A34A);
const verdeClaro = Color(0xFFDCFCE7);
const menta = Color(0xFFC8F6D5);
const pizarra = Color(0xFF1E293B);
const fondo = Color(0xFFF1F5F9);

ThemeData temaPorra() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: verde, primary: verde),
    fontFamily: 'Montserrat',
    scaffoldBackgroundColor: fondo,
    appBarTheme: const AppBarTheme(
      backgroundColor: pizarra,
      foregroundColor: Colors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: verdeClaro,
    ),
  );
}
