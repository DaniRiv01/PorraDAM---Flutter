import '../domain/models/equipo.dart';
import '../domain/models/marcador.dart';
import '../domain/models/partido.dart';

class JornadaDePrueba {
  static final List<Equipo> equipos = [
    Equipo(id: "1", nombre: "Atlético de Madrid", siglas: "ATM", colorHex: 0xFFE53935, assetImage: "assets/images/escudo_atm.webp"),
    Equipo(id: "2", nombre: "Real Madrid", siglas: "RMA", colorHex: 0xFFFFFFFF, assetImage: "assets/images/escudo_rma.webp"),
    Equipo(id: "3", nombre: "FC Barcelona", siglas: "FCB", colorHex: 0xFF1E88E5, assetImage: "assets/images/escudo_fcb.webp"),
    Equipo(id: "4", nombre: "Valencia CF", siglas: "VAL", colorHex: 0xFFFFFFFF, assetImage: "assets/images/escudo_val.webp"),
    Equipo(id: "5", nombre: "Sevilla FC", siglas: "SEV", colorHex: 0xFFE53935, assetImage: "assets/images/escudo_sev.webp"),
    Equipo(id: "6", nombre: "Real Betis", siglas: "BET", colorHex: 0xFF43A047, assetImage: "assets/images/escudo_bet.webp"),
  ];

  static final List<Partido> partidos = [
    Partido(
      id: "p1", 
      equipoLocal: equipos[0], 
      equipoVisitante: equipos[1]
    ),
    Partido(
      id: "p2", 
      equipoLocal: equipos[2], 
      equipoVisitante: equipos[3], 
      resultadoReal: Marcador(golesLocal: 2, golesVisitante: 1), 
      porraUsuario: Marcador(golesLocal: 1, golesVisitante: 1), 
      puntosObtenidos: 2
    ),
    Partido(
      id: "p3", 
      equipoLocal: equipos[4], 
      equipoVisitante: equipos[5]
    )
  ];
}
