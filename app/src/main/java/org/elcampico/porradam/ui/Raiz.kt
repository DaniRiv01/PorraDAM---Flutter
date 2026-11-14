package org.elcampico.porradam.ui

import androidx.compose.runtime.*
import org.elcampico.porradam.ui.screens.BienvenidaScreen
import org.elcampico.porradam.ui.theme.PorraDAMTheme

@Composable
fun Raiz() {
    var perfilCreado by remember { mutableStateOf(false) }

    PorraDAMTheme {
        if (perfilCreado) {
            PorraApp()
        } else {
            BienvenidaScreen(onEntrar = { alias, grupo ->
                perfilCreado = true
            })
        }
    }
}
