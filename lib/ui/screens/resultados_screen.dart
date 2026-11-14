import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/porra_repository.dart';
import '../components/partido_card.dart';

class ResultadosScreen extends StatelessWidget {
  const ResultadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
              // Cabecera Blanca de Resultados
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Resultados', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Row(
                            children: [
                              Text('Jornada 1', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                              Icon(Icons.expand_more, size: 16)
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Resultados oficiales y puntos obtenidos', style: TextStyle(color: Colors.black54, fontSize: 14)),
                  ],
                ),
              ),
              
              // Lista de Partidos (Modo Resultado)
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 80),
                  itemCount: partidos.length,
                  itemBuilder: (context, index) {
                    return PartidoCard(partido: partidos[index], isResultadoMode: true);
                  },
                ),
              ),
            ],
          );
        },
      ),
      
      // Botón flotante inferior (Resumen de puntos)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
            border: Border.all(color: Colors.grey.shade200)
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 20),
                  SizedBox(width: 8),
                  Text('Total jornada', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
              Text('+22 pts', style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
