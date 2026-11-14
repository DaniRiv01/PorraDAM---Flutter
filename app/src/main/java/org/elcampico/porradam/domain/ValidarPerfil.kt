package org.elcampico.porradam.domain

object ValidarPerfil {
    const val MAX_ALIAS = 15

    fun validarAlias(alias: String): Boolean {
        if (alias.length !in 2..MAX_ALIAS) return false
        if (alias.isBlank()) return false
        return true
    }

    fun normalizarGrupo(grupo: String): String {
        return grupo.trim().uppercase()
    }

    fun validarGrupo(grupo: String): Boolean {
        val normalizado = normalizarGrupo(grupo)
        val regex = "^[A-Z]{2,5}-\\d{4}$".toRegex()
        return regex.matches(normalizado)
    }
}
