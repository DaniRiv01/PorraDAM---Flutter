import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../bienvenida/providers/alias_provider.dart';
import '../data/partidos_local.dart';
import '../models/partido.dart';
import '../widgets/tarjeta_partido.dart';

/// Jornada: lista de partidos leída de un JSON con FutureBuilder.
/// Está dentro de la ShellRoute, así que NO tiene Scaffold propio.
class PantallaJornada extends ConsumerStatefulWidget {
  const PantallaJornada({super.key});

  @override
  ConsumerState<PantallaJornada> createState() => _PantallaJornadaState();
}

class _PantallaJornadaState extends ConsumerState<PantallaJornada> {
  // El Future se crea UNA vez y se guarda (nunca dentro de build).
  late final Future<List<Partido>> _futuro = cargarPartidos();

  @override
  Widget build(BuildContext context) {
    final alias = ref.watch(aliasProvider);

    return FutureBuilder<List<Partido>>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final partidos = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: partidos.length + 1, // +1 por el título
          itemBuilder: (context, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Hola, $alias. Escribe tu pronóstico:',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              );
            }
            return TarjetaPartido(partido: partidos[i - 1]);
          },
        );
      },
    );
  }
}
