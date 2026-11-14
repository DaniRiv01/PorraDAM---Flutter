package org.elcampico.porradam.ui.screens

import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import org.elcampico.porradam.R
import org.elcampico.porradam.domain.ValidarPerfil

@Composable
fun BienvenidaScreen(onEntrar: (String, String) -> Unit) {
    var alias by remember { mutableStateOf("") }
    var grupo by remember { mutableStateOf("") }
    var aliasError by remember { mutableStateOf(false) }
    var grupoError by remember { mutableStateOf(false) }

    Column(
        modifier = Modifier.fillMaxSize().padding(32.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {
        Text(
            text = stringResource(R.string.app_name),
            style = MaterialTheme.typography.titleLarge,
            color = MaterialTheme.colorScheme.primary
        )
        Spacer(modifier = Modifier.height(32.dp))
        
        OutlinedTextField(
            value = alias,
            onValueChange = { alias = it; aliasError = false },
            label = { Text(stringResource(R.string.alias)) },
            isError = aliasError,
            singleLine = true,
            modifier = Modifier.fillMaxWidth()
        )
        if (aliasError) Text(stringResource(R.string.error_alias), color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)

        Spacer(modifier = Modifier.height(16.dp))

        OutlinedTextField(
            value = grupo,
            onValueChange = { grupo = it; grupoError = false },
            label = { Text(stringResource(R.string.codigo_grupo)) },
            isError = grupoError,
            singleLine = true,
            modifier = Modifier.fillMaxWidth()
        )
        if (grupoError) Text(stringResource(R.string.error_grupo), color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)

        Spacer(modifier = Modifier.height(32.dp))

        Button(
            onClick = {
                val aliasValido = ValidarPerfil.validarAlias(alias)
                val grupoValido = ValidarPerfil.validarGrupo(grupo)
                aliasError = !aliasValido
                grupoError = !grupoValido
                if (aliasValido && grupoValido) onEntrar(alias, ValidarPerfil.normalizarGrupo(grupo))
            },
            modifier = Modifier.fillMaxWidth()
        ) {
            Text(stringResource(R.string.entrar))
        }
    }
}
