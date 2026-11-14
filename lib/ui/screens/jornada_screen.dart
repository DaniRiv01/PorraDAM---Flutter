import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/porra_repository.dart';
import '../components/partido_card.dart';

class JornadaScreen extends StatelessWidget {
  const JornadaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Permite ver la foto de fondo del MainShell
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Hacemos la AppBar también transparente
        title: const Text('Porra DAM', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text('38 pts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          )
        ],
      ),
      body: Consumer<PorraRepository>(
        builder: (context, repository, child) {
          final partidos = repository.partidos;
          return Column(
            children: [
              // Cabecera "Jornada 1"
              Container(
                // Fondo totalmente transparente (así se ve solo la foto limpia con su propio gradiente negro)
                color: Colors.transparent,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Jornada 1', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Tu porra para esta jornada', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.white.withValues(alpha: 0.9)),
                        const SizedBox(width: 8),
                        Text('Se cierra el: Sáb 12 oct • 16:00', style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12)),
                      ],
                    )
                  ],
                ),
              ),
              
              // Capa blanca redondeada que engloba toda la lista (como en la foto 1)
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F9FA), // Gris clarito
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    )
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 16, bottom: 80), // Padding inferior para el botón
                    itemCount: partidos.length,
                    itemBuilder: (context, index) {
                      return PartidoCard(partido: partidos[index], isResultadoMode: false);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
      // Botón flotante inferior (Guardar pronósticos)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {},
            child: const Text('Guardar pronósticos'),
          ),
        ),
      ),
    );
  }
}
