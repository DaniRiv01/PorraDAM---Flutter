import 'package:flutter/material.dart';
import '../../domain/models/equipo.dart';
import '../../domain/models/partido.dart';
import 'escudo_equipo.dart';

class PartidoCard extends StatelessWidget {
  final Partido partido;
  final bool isResultadoMode; // Si es true, muestra los "+8" pts. Si es false, muestra selects.

  const PartidoCard({
    super.key, 
    required this.partido, 
    this.isResultadoMode = false
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Columna Izquierda (Equipos)
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildEquipoRow(partido.equipoLocal, context),
                  const SizedBox(height: 16),
                  _buildEquipoRow(partido.equipoVisitante, context),
                ],
              ),
            ),

            // Columna Central (Resultados / Dropdowns)
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildSelector(isResultadoMode ? partido.resultadoReal?.golesLocal : partido.porraUsuario?.golesLocal),
                  const SizedBox(height: 12),
                  _buildSelector(isResultadoMode ? partido.resultadoReal?.golesVisitante : partido.porraUsuario?.golesVisitante),
                ],
              ),
            ),

            // Columna Derecha (Puntos obtenidos en modo resultado)
            if (isResultadoMode) ...[
              const SizedBox(width: 8),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildPuntosBadge(partido.puntosObtenidos ?? 0),
                    const SizedBox(height: 8),
                    Text(
                      'Tu porra: ${partido.porraUsuario?.golesLocal ?? '-'}-${partido.porraUsuario?.golesVisitante ?? '-'}',
                      style: const TextStyle(fontSize: 10, color: Colors.black54),
                      textAlign: TextAlign.right,
                    )
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildEquipoRow(Equipo equipo, BuildContext context) {
    return Row(
      children: [
        EscudoEquipo(equipo: equipo, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            equipo.nombre, 
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildSelector(int? goles) {
    // Si estamos en modo resultado y hay goles reales, mostramos solo el número
    if (isResultadoMode && goles != null) {
      return Text(
        goles.toString(),
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      );
    }
    
    // Si es modo porra, mostramos una pequeña caja que simula un "Dropdown"
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(goles?.toString() ?? '1', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(width: 4),
          const Icon(Icons.expand_more, size: 16, color: Colors.black54),
        ],
      ),
    );
  }

  Widget _buildPuntosBadge(int puntos) {
    Color badgeColor = puntos > 0 ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE);
    Color textColor = puntos > 0 ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
    String prefix = puntos > 0 ? '+' : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$prefix$puntos',
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
