import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/tema.dart';
import '../../../core/widgets/escudo_equipo.dart';
import '../../jornada/providers/pronosticos_provider.dart';
import '../providers/puntos_provider.dart';
import '../puntuacion.dart';

/// Resultados: partidos ya jugados, tu pronóstico y los puntos totales.
class PantallaResultados extends ConsumerWidget {
  const PantallaResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jugados = ref.watch(partidosJugadosProvider);
    final pronosticos = ref.watch(pronosticosProvider);
    final total = ref.watch(puntosTotalesProvider);

    return Column(
      children: [
        Container(
          width: double.infinity,
          color: verdeClaro,
          padding: const EdgeInsets.all(16),
          child: Text(
            'Puntos totales: $total',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: jugados.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (partidos) => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: partidos.length,
              itemBuilder: (context, i) {
                final partido = partidos[i];
                final p = pronosticos[partido.id];
                final puntos = p == null ? 0 : puntosDe(p, partido);
                return Card(
                  child: ListTile(
                    leading: EscudoEquipo(equipo: partido.local),
                    title: Text(
                      '${partido.local} ${partido.golesLocal} - '
                      '${partido.golesVisitante} ${partido.visitante}',
                    ),
                    subtitle: Text(
                      p == null
                          ? 'Sin pronóstico'
                          : 'Tu porra: ${p.local} - ${p.visitante}',
                    ),
                    trailing: Text(
                      '+$puntos',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: verde,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
