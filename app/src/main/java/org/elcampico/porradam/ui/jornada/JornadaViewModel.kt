package org.elcampico.porradam.ui.jornada

import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.stateIn
import org.elcampico.porradam.PorraApplication
import org.elcampico.porradam.data.model.Partido
import org.elcampico.porradam.data.repository.PorraRepository

sealed interface JornadaUiState {
    data object Cargando : JornadaUiState
    data class Listo(val partidos: List<Partido>) : JornadaUiState
    data class Error(val mensaje: String) : JornadaUiState
}

class JornadaViewModel(
    private val repository: PorraRepository
) : ViewModel() {

    val uiState: StateFlow<JornadaUiState> = repository.obtenerPartidosJornada()
        .map { partidos ->
            if (partidos.isEmpty()) JornadaUiState.Cargando
            else JornadaUiState.Listo(partidos)
        }
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5_000),
            initialValue = JornadaUiState.Cargando
        )

    companion object {
        val Factory: ViewModelProvider.Factory = viewModelFactory {
            initializer {
                val app = (this[ViewModelProvider.AndroidViewModelFactory.APPLICATION_KEY] as PorraApplication)
                JornadaViewModel(app.contenedor.porraRepository)
            }
        }
    }
}
