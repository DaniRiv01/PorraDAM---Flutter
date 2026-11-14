package org.elcampico.porradam.data.repository

import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update
import org.elcampico.porradam.data.JornadaDePrueba
import org.elcampico.porradam.data.model.Marcador
import org.elcampico.porradam.data.model.Partido

class PorraRepositoryEnMemoria : PorraRepository {
    private val partidos = MutableStateFlow(JornadaDePrueba.partidos)

    override fun obtenerPartidosJornada(): Flow<List<Partido>> = partidos

    override suspend fun guardarPronostico(partidoId: String, golesLocal: Int, golesVisitante: Int) {
        partidos.update { lista ->
            lista.map { p -> 
                if (p.id == partidoId) p.copy(porraUsuario = Marcador(golesLocal, golesVisitante)) else p 
            }
        }
    }

    override suspend fun refrescarDatosRed() {}
}
