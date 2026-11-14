package org.elcampico.porradam.ui.screens

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import org.elcampico.porradam.R
import org.elcampico.porradam.ui.components.PartidoCard
import org.elcampico.porradam.ui.jornada.JornadaUiState
import org.elcampico.porradam.ui.jornada.JornadaViewModel

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PantallaJornada(
    onPartidoClick: (String) -> Unit,
    viewModel: JornadaViewModel = viewModel(factory = JornadaViewModel.Factory)
) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()

    Scaffold(
        topBar = { TopAppBar(title = { Text(stringResource(R.string.jornada)) }) }
    ) { paddingValues ->
        Box(modifier = Modifier.fillMaxSize().padding(paddingValues), contentAlignment = Alignment.Center) {
            when (val state = uiState) {
                is JornadaUiState.Cargando -> CircularProgressIndicator()
                is JornadaUiState.Error -> Text(state.mensaje, color = MaterialTheme.colorScheme.error)
                is JornadaUiState.Listo -> {
                    LazyColumn(
                        modifier = Modifier.fillMaxSize(),
                        contentPadding = PaddingValues(16.dp),
                        verticalArrangement = Arrangement.spacedBy(16.dp)
                    ) {
                        items(items = state.partidos, key = { it.id }) { partido ->
                            PartidoCard(
                                partido = partido,
                                modifier = Modifier.clickable { onPartidoClick(partido.id) }
                            )
                        }
                    }
                }
            }
        }
    }
}
