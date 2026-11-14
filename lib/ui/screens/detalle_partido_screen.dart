import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/porra_repository.dart';

class DetallePartidoScreen extends StatelessWidget {
  final String partidoId;

  const DetallePartidoScreen({super.key, required this.partidoId});

  @override
  Widget build(BuildContext context) {
    final partido = context.read<PorraRepository>().partidos.firstWhere((p) => p.id == partidoId);

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Center(
        child: Text('Hacer Porra: ${partido.equipoLocal.nombre} vs ${partido.equipoVisitante.nombre}'),
      ),
    );
  }
}
