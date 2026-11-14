package org.elcampico.porradam.domain

import org.elcampico.porradam.data.model.Marcador

fun calcularPuntos(resultadoReal: Marcador?, porraUsuario: Marcador?): Int {
    if (resultadoReal == null || porraUsuario == null) return 0
    
    if (resultadoReal.golesLocal == porraUsuario.golesLocal && 
        resultadoReal.golesVisitante == porraUsuario.golesVisitante) {
        return 8
    }
    
    var puntos = 0
    val signoReal = obtenerSigno(resultadoReal)
    val signoPorra = obtenerSigno(porraUsuario)
    if (signoReal == signoPorra) puntos += 2
    
    if (resultadoReal.golesLocal == porraUsuario.golesLocal) puntos += 2
    if (resultadoReal.golesVisitante == porraUsuario.golesVisitante) puntos += 2
    
    return puntos
}

private fun obtenerSigno(marcador: Marcador): Char {
    return when {
        marcador.golesLocal > marcador.golesVisitante -> '1'
        marcador.golesLocal < marcador.golesVisitante -> '2'
        else -> 'X'
    }
}
