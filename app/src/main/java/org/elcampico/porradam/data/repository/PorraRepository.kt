package org.elcampico.porradam.data.repository

import kotlinx.coroutines.flow.Flow
import org.elcampico.porradam.data.model.Partido

interface PorraRepository {
    fun obtenerPartidosJornada(): Flow<List<Partido>>
    suspend fun guardarPronostico(partidoId: String, golesLocal: Int, golesVisitante: Int)
    suspend fun refrescarDatosRed()
}
