import '../models/marcador.dart';

class CalcularPuntos {
  static int calcular(Marcador? resultadoReal, Marcador? porraUsuario) {
    if (resultadoReal == null || porraUsuario == null) return 0;

    if (resultadoReal.golesLocal == porraUsuario.golesLocal &&
        resultadoReal.golesVisitante == porraUsuario.golesVisitante) {
      return 8;
    }

    int puntos = 0;
    String signoReal = _obtenerSigno(resultadoReal);
    String signoPorra = _obtenerSigno(porraUsuario);
    
    if (signoReal == signoPorra) puntos += 2;

    if (resultadoReal.golesLocal == porraUsuario.golesLocal) puntos += 2;
    if (resultadoReal.golesVisitante == porraUsuario.golesVisitante) puntos += 2;

    return puntos;
  }

  static String _obtenerSigno(Marcador marcador) {
    if (marcador.golesLocal > marcador.golesVisitante) return '1';
    if (marcador.golesLocal < marcador.golesVisitante) return '2';
    return 'X';
  }
}
