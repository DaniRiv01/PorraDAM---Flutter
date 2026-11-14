import 'package:flutter/foundation.dart';
import '../domain/models/marcador.dart';
import '../domain/models/partido.dart';
import 'jornada_prueba.dart';

class PorraRepository extends ChangeNotifier {
  List<Partido> _partidos = JornadaDePrueba.partidos;

  List<Partido> get partidos => _partidos;

  void guardarPronostico(String partidoId, int golesLocal, int golesVisitante) {
    _partidos = _partidos.map((p) {
      if (p.id == partidoId) {
        return p.copyWith(
          porraUsuario: Marcador(golesLocal: golesLocal, golesVisitante: golesVisitante)
        );
      }
      return p;
    }).toList();
    
    notifyListeners();
  }
}
