import 'package:flutter/material.dart';

import '../data/equipos_local.dart';
import '../models/equipo.dart';

/// Equipos (nota extra): CircleAvatar de color con las iniciales,
/// leídos de assets/datos/equipos.json.
class PantallaEquipos extends StatefulWidget {
  const PantallaEquipos({super.key});

  @override
  State<PantallaEquipos> createState() => _PantallaEquiposState();
}

class _PantallaEquiposState extends State<PantallaEquipos> {
  late final Future<List<Equipo>> _futuro = cargarEquipos();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Equipo>>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final equipos = snapshot.data!;
        return ListView.builder(
          itemCount: equipos.length,
          itemBuilder: (context, i) {
            final e = equipos[i];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(e.color),
                foregroundColor: Colors.white,
                child: Text(e.iniciales, style: const TextStyle(fontSize: 12)),
              ),
              title: Text(e.nombre),
            );
          },
        );
      },
    );
  }
}
