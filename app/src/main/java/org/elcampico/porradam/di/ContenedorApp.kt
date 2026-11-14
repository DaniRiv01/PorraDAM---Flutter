package org.elcampico.porradam.di

import android.content.Context
import org.elcampico.porradam.data.repository.PorraRepository
import org.elcampico.porradam.data.repository.PorraRepositoryEnMemoria

interface ContenedorApp {
    val porraRepository: PorraRepository
}

class ContenedorAppImpl(private val context: Context) : ContenedorApp {
    override val porraRepository: PorraRepository by lazy {
        PorraRepositoryEnMemoria()
    }
}
