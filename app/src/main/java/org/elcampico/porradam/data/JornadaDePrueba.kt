package org.elcampico.porradam.data

import org.elcampico.porradam.data.model.Equipo
import org.elcampico.porradam.data.model.Marcador
import org.elcampico.porradam.data.model.Partido

object JornadaDePrueba {
    val equipos = listOf(
        Equipo("1", "Atlético Marina", "ATM", 0xFFE53935),
        Equipo("2", "Racing Costa", "RCO", 0xFF1E88E5),
        Equipo("3", "UD Huerta", "UDH", 0xFF43A047),
        Equipo("4", "Sporting Valle", "SVA", 0xFFFB8C00)
    )

    val partidos = listOf(
        Partido("p1", equipos[0], equipos[1], null, null, null),
        Partido("p2", equipos[2], equipos[3], Marcador(2, 1), Marcador(1, 1), 2)
    )
}
