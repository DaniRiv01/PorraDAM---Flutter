import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam_flutter/features/jornada/models/partido.dart';
import 'package:porra_dam_flutter/features/jornada/models/pronostico.dart';
import 'package:porra_dam_flutter/features/resultados/puntuacion.dart';

void main() {
  const resultado = Partido(
    id: 1,
    jornada: 1,
    local: 'A',
    visitante: 'B',
    golesLocal: 2,
    golesVisitante: 1,
  );

  test('resultado exacto vale 8 puntos', () {
    const p = Pronostico(partidoId: 1, local: 2, visitante: 1);
    expect(puntosDe(p, resultado), 8);
  });

  test('solo acertar el ganador vale 2 puntos', () {
    const p = Pronostico(partidoId: 1, local: 3, visitante: 0);
    expect(puntosDe(p, resultado), 2);
  });

  test('ganador y goles del local valen 4 puntos', () {
    const p = Pronostico(partidoId: 1, local: 2, visitante: 0);
    expect(puntosDe(p, resultado), 4);
  });

  test('fallarlo todo vale 0 puntos', () {
    const p = Pronostico(partidoId: 1, local: 0, visitante: 3);
    expect(puntosDe(p, resultado), 0);
  });
}
