package org.elcampico.porradam.data.local

import androidx.room.Dao
import androidx.room.Query
import androidx.room.Upsert
import kotlinx.coroutines.flow.Flow

@Dao
interface PronosticoDao {
    @Query("SELECT * FROM pronosticos")
    fun obtenerTodos(): Flow<List<PronosticoEntity>>

    @Upsert
    suspend fun guardar(pronostico: PronosticoEntity)
}
