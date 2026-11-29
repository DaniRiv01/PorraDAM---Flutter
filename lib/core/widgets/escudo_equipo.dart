import 'package:flutter/material.dart';

import '../escudos.dart';

/// Escudo de un equipo. Si no tenemos imagen, un icono genérico.
class EscudoEquipo extends StatelessWidget {
  const EscudoEquipo({super.key, required this.equipo});

  final String equipo;

  @override
  Widget build(BuildContext context) {
    final ruta = escudos[equipo];
    if (ruta == null) return const Icon(Icons.shield, size: 28);
    return Image.asset(ruta, width: 28, height: 28);
  }
}
