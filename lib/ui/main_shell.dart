import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Permite ver el fondo
      body: Stack(
        children: [
          // Imagen de fondo persistente
          Positioned.fill(
            child: Image.asset(
              'assets/images/fondo_pantalla_hd.webp',
              fit: BoxFit.cover,
            ),
          ),
          
          // Degradado base sutil para mejorar el contraste
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.4),
            ),
          ),
          
          // El contenido de la pestaña actual
          SafeArea(child: navigationShell),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          destinations: [
            _buildNavDestination(0, Icons.calendar_today_outlined, Icons.calendar_today, 'Jornada'),
            _buildNavDestination(1, Icons.sports_soccer_outlined, Icons.sports_soccer, 'Resultados'),
            _buildNavDestination(2, Icons.leaderboard_outlined, Icons.leaderboard, 'Clasificación'),
            _buildNavDestination(3, Icons.person_outline, Icons.person, 'Perfil'),
          ],
        ),
      ),
    );
  }

  NavigationDestination _buildNavDestination(int index, IconData iconOutlined, IconData iconFilled, String label) {
    final isSelected = index == navigationShell.currentIndex;
    return NavigationDestination(
      icon: Icon(isSelected ? iconFilled : iconOutlined), 
      label: label,
    );
  }
}
