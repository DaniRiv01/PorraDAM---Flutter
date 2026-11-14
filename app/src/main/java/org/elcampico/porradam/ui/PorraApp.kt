package org.elcampico.porradam.ui

import androidx.compose.foundation.layout.padding
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.navigation.NavDestination.Companion.hasRoute
import androidx.navigation.NavDestination.Companion.hierarchy
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import org.elcampico.porradam.R
import org.elcampico.porradam.ui.navigation.Destino
import org.elcampico.porradam.ui.screens.PantallaJornada

@Composable
fun PorraApp() {
    val navController = rememberNavController()

    Scaffold(
        bottomBar = {
            NavigationBar {
                val navBackStackEntry by navController.currentBackStackEntryAsState()
                val currentDestination = navBackStackEntry?.destination

                NavigationBarItem(
                    selected = currentDestination?.hierarchy?.any { it.hasRoute(Destino.Jornada::class) } == true,
                    onClick = { navController.navigate(Destino.Jornada) { launchSingleTop = true; restoreState = true } },
                    icon = { Text("J") },
                    label = { Text(stringResource(R.string.jornada)) }
                )
                NavigationBarItem(
                    selected = currentDestination?.hierarchy?.any { it.hasRoute(Destino.Resultados::class) } == true,
                    onClick = { navController.navigate(Destino.Resultados) { launchSingleTop = true; restoreState = true } },
                    icon = { Text("R") },
                    label = { Text(stringResource(R.string.resultados)) }
                )
                NavigationBarItem(
                    selected = currentDestination?.hierarchy?.any { it.hasRoute(Destino.Clasificacion::class) } == true,
                    onClick = { navController.navigate(Destino.Clasificacion) { launchSingleTop = true; restoreState = true } },
                    icon = { Text("C") },
                    label = { Text(stringResource(R.string.clasificacion)) }
                )
                NavigationBarItem(
                    selected = currentDestination?.hierarchy?.any { it.hasRoute(Destino.Perfil::class) } == true,
                    onClick = { navController.navigate(Destino.Perfil) { launchSingleTop = true; restoreState = true } },
                    icon = { Text("P") },
                    label = { Text(stringResource(R.string.perfil)) }
                )
            }
        }
    ) { paddingValues ->
        NavHost(
            navController = navController,
            startDestination = Destino.Jornada,
            modifier = Modifier.padding(paddingValues)
        ) {
            composable<Destino.Jornada> {
                PantallaJornada(onPartidoClick = { id -> 
                    navController.navigate(Destino.DetallePartido(id))
                })
            }
            composable<Destino.Resultados> { Text("Pantalla Resultados") }
            composable<Destino.Clasificacion> { Text("Pantalla Clasificación") }
            composable<Destino.Perfil> { Text("Pantalla Perfil") }
            composable<Destino.DetallePartido> { Text("Detalle de partido") }
        }
    }
}
