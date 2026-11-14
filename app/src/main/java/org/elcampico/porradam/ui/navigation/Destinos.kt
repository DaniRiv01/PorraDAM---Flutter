package org.elcampico.porradam.ui.navigation

import kotlinx.serialization.Serializable

@Serializable
sealed interface Destino {
    @Serializable data object Jornada : Destino
    @Serializable data object Resultados : Destino
    @Serializable data object Clasificacion : Destino
    @Serializable data object Perfil : Destino
    @Serializable data class DetallePartido(val partidoId: String) : Destino
}
