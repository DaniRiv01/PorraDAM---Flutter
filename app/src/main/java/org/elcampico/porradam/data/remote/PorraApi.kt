package org.elcampico.porradam.data.remote

import kotlinx.serialization.Serializable
import retrofit2.http.GET

@Serializable
data class PartidoDto(
    val id: String,
    val local: String,
    val visitante: String,
    val golesLocalReal: Int? = null,
    val golesVisitanteReal: Int? = null
)

interface PorraApi {
    @GET("jornada_actual.json")
    suspend fun obtenerJornada(): List<PartidoDto>
}
