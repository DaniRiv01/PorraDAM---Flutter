package org.elcampico.porradam.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import org.elcampico.porradam.data.model.Equipo

@Composable
fun EscudoEquipo(equipo: Equipo, modifier: Modifier = Modifier) {
    val backgroundColor = Color(equipo.colorHex)
    val contentColor = if (backgroundColor.luminance() > 0.5f) Color.Black else Color.White

    Box(
        modifier = modifier
            .background(color = backgroundColor, shape = CircleShape)
            .border(width = 1.dp, color = Color.Gray, shape = CircleShape),
        contentAlignment = Alignment.Center
    ) {
        Text(
            text = equipo.siglas,
            color = contentColor,
            fontWeight = FontWeight.Bold,
            fontSize = 12.sp
        )
    }
}
