package org.elcampico.porradam.ui.theme

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable

private val LightColorScheme = lightColorScheme(
    primary = Verde,
    background = Papel,
    surface = Papel,
    onPrimary = Papel,
    onBackground = Tinta,
    onSurface = Tinta,
    onSurfaceVariant = TintaSuave
)

@Composable
fun PorraDAMTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = LightColorScheme,
        typography = Typography,
        content = content
    )
}
