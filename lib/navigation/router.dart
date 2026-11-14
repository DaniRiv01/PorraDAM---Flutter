import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ui/main_shell.dart';
import '../ui/screens/bienvenida_screen.dart';
import '../ui/screens/jornada_screen.dart';
import '../ui/screens/resultados_screen.dart';
import '../ui/screens/clasificacion_screen.dart';
import '../ui/screens/perfil_screen.dart';
import '../ui/screens/detalle_partido_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final sectionNavigatorKey = GlobalKey<NavigatorState>();

Future<GoRouter> createRouter() async {
  final prefs = await SharedPreferences.getInstance();
  final perfilCreado = prefs.getBool('perfilCreado') ?? false;

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: perfilCreado ? '/jornada' : '/bienvenida',
    routes: [
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const BienvenidaScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/jornada',
                builder: (context, state) => const JornadaScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/resultados',
                builder: (context, state) => const ResultadosScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/clasificacion',
                builder: (context, state) => const ClasificacionScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/perfil',
                builder: (context, state) => const PerfilScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/detalle/:id',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return DetallePartidoScreen(partidoId: id);
        },
      ),
    ],
  );
}
