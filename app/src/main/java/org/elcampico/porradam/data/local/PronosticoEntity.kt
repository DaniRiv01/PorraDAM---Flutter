package org.elcampico.porradam.data.local

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "pronosticos")
data class PronosticoEntity(
    @PrimaryKey val partidoId: String,
    val golesLocal: Int,
    val golesVisitante: Int
)
