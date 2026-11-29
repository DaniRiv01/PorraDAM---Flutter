import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/resultados/providers/puntos_provider.dart';
import 'tema.dart';

/// El ÚNICO Scaffold de las pestañas: AppBar + barra inferior.
/// child es la pestaña activa que le pasa la ShellRoute.
class ScaffoldPrincipal extends ConsumerWidget {
  const ScaffoldPrincipal({super.key, required this.child});

  final Widget child;

  static const _rutas = ['/jornada', '/resultados', '/equipos'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ruta = GoRouterState.of(context).uri.path;
    final indice = _rutas.indexOf(ruta);
    final puntos = ref.watch(puntosTotalesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Porra DAM'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              label: Text('$puntos pts'),
              backgroundColor: menta,
            ),
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice < 0 ? 0 : indice,
        onDestinationSelected: (i) => context.go(_rutas[i]),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.sports_soccer), label: 'Jornada'),
          NavigationDestination(icon: Icon(Icons.fact_check), label: 'Resultados'),
          NavigationDestination(icon: Icon(Icons.shield), label: 'Equipos'),
        ],
      ),
    );
  }
}
