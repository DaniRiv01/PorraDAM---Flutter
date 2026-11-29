import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/partido.dart';

/// Lee los partidos de assets/datos/partidos.json.
/// loadString: archivo → texto · jsonDecode: texto → lista de mapas ·
/// fromJson: mapa → Partido.
Future<List<Partido>> cargarPartidos() async {
  final texto = await rootBundle.loadString('assets/datos/partidos.json');
  final lista = jsonDecode(texto) as List;
  return lista
      .map((e) => Partido.fromJson(e as Map<String, dynamic>))
      .toList();
}
