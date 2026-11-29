import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/bienvenida/providers/alias_provider.dart';
import '../features/bienvenida/screens/pantalla_bienvenida.dart';
import '../features/equipos/screens/pantalla_equipos.dart';
import '../features/jornada/screens/pantalla_jornada.dart';
import '../features/resultados/screens/pantalla_resultados.dart';
import 'scaffold_principal.dart';

/// El router vive en un provider para poder leer el alias en el redirect.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/jornada',
    redirect: (context, state) {
      final alias = ref.read(aliasProvider);
      final enBienvenida = state.matchedLocation == '/bienvenida';
      if (alias.isEmpty && !enBienvenida) return '/bienvenida'; // sin alias
      return null; // seguir
    },
    routes: [
      // Bienvenida: fuera del shell.
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const PantallaBienvenida(),
      ),
      // Pestañas: comparten el Scaffold de ScaffoldPrincipal.
      ShellRoute(
        builder: (context, state, child) => ScaffoldPrincipal(child: child),
        routes: [
          GoRoute(
            path: '/jornada',
            builder: (context, state) => const PantallaJornada(),
          ),
          GoRoute(
            path: '/resultados',
            builder: (context, state) => const PantallaResultados(),
          ),
          GoRoute(
            path: '/equipos',
            builder: (context, state) => const PantallaEquipos(),
          ),
        ],
      ),
    ],
  );
});
