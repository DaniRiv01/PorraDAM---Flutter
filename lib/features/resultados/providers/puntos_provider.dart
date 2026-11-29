import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../jornada/data/partidos_local.dart';
import '../../jornada/models/partido.dart';
import '../../jornada/providers/pronosticos_provider.dart';
import '../puntuacion.dart';

/// Resultados oficiales: los partidos del JSON que ya tienen marcador.
final partidosJugadosProvider = FutureProvider<List<Partido>>((ref) async {
  final partidos = await cargarPartidos();
  return partidos.where((p) => p.jugado).toList();
});

/// Estado derivado: se recalcula solo cuando cambian los pronósticos o los
/// resultados. No hay ninguna variable que guarde los puntos.
final puntosTotalesProvider = Provider<int>((ref) {
  final pronosticos = ref.watch(pronosticosProvider);
  final partidos = ref.watch(partidosJugadosProvider).value ?? const [];
  var total = 0;
  for (final partido in partidos) {
    final p = pronosticos[partido.id];
    if (p != null) total += puntosDe(p, partido);
  }
  return total;
});
