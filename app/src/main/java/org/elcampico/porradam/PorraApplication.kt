package org.elcampico.porradam

import android.app.Application
import org.elcampico.porradam.di.ContenedorApp
import org.elcampico.porradam.di.ContenedorAppImpl

class PorraApplication : Application() {
    lateinit var contenedor: ContenedorApp
        private set

    override fun onCreate() {
        super.onCreate()
        contenedor = ContenedorAppImpl(this)
    }
}
