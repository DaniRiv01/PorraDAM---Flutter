import 'equipo.dart';
import 'marcador.dart';

class Partido {
  final String id;
  final Equipo equipoLocal;
  final Equipo equipoVisitante;
  final Marcador? resultadoReal;
  final Marcador? porraUsuario;
  final int? puntosObtenidos;

  Partido({
    required this.id,
    required this.equipoLocal,
    required this.equipoVisitante,
    this.resultadoReal,
    this.porraUsuario,
    this.puntosObtenidos,
  });

  Partido copyWith({
    String? id,
    Equipo? equipoLocal,
    Equipo? equipoVisitante,
    Marcador? resultadoReal,
    Marcador? porraUsuario,
    int? puntosObtenidos,
  }) {
    return Partido(
      id: id ?? this.id,
      equipoLocal: equipoLocal ?? this.equipoLocal,
      equipoVisitante: equipoVisitante ?? this.equipoVisitante,
      resultadoReal: resultadoReal ?? this.resultadoReal,
      porraUsuario: porraUsuario ?? this.porraUsuario,
      puntosObtenidos: puntosObtenidos ?? this.puntosObtenidos,
    );
  }
}
