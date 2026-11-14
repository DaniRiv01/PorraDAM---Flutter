package org.elcampico.porradam.data.local

import androidx.room.Database
import androidx.room.RoomDatabase

@Database(entities = [PronosticoEntity::class], version = 1, exportSchema = false)
abstract class PorraDatabase : RoomDatabase() {
    abstract fun pronosticoDao(): PronosticoDao
}
