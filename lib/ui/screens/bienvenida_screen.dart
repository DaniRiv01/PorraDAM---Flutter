import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import '../../domain/usecases/validar_perfil.dart';

class BienvenidaScreen extends StatefulWidget {
  const BienvenidaScreen({super.key});

  @override
  State<BienvenidaScreen> createState() => _BienvenidaScreenState();
}

class _BienvenidaScreenState extends State<BienvenidaScreen> {
  final _aliasController = TextEditingController();
  final _grupoController = TextEditingController();
  
  String? _aliasError;
  String? _grupoError;

  void _entrar() async {
    final alias = _aliasController.text;
    final grupo = _grupoController.text;

    final aliasValido = ValidarPerfil.validarAlias(alias);
    final grupoValido = ValidarPerfil.validarGrupo(grupo);

    setState(() {
      _aliasError = aliasValido ? null : 'Alias no válido.';
      _grupoError = grupoValido ? null : 'Formato incorrecto.';
    });

    if (aliasValido && grupoValido) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('perfilCreado', true);
      await prefs.setString('alias', alias);
      await prefs.setString('grupo', ValidarPerfil.normalizarGrupo(grupo));

      if (mounted) context.go('/jornada');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Imagen de fondo de estadio de fútbol
          Image.asset(
            'assets/images/fondo_pantalla_hd.webp', // Extensión corregida a .webp
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(color: Colors.green.shade900),
          ),
          
          // Degradado oscuro para que el texto sea legible
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8), // Actualizado a withValues
                ],
                stops: const [0.3, 1.0],
              ),
            ),
          ),
          
          // Textos e inputs
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Título principal (Porra DAM)
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, fontFamily: 'Montserrat'),
                      children: [
                        TextSpan(text: 'Porra ', style: TextStyle(color: Colors.white)),
                        TextSpan(text: 'DAM', style: TextStyle(color: Color(0xFFA5D6A7))), // Verde claro
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Subtítulo
                  const Text(
                    'Pronostica los partidos de cada jornada\ny compite con tu clase.\n¿Quién acertará más?',
                    style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
                  ),
                  const SizedBox(height: 32),

                  // Tarjeta blanca para el formulario
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('TU ALIAS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _aliasController,
                          decoration: InputDecoration(
                            hintText: 'Escribe tu nombre o alias',
                            prefixIcon: const Icon(Icons.person_outline),
                            errorText: _aliasError,
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        const Text('CÓDIGO DEL GRUPO', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _grupoController,
                          decoration: InputDecoration(
                            hintText: 'p. ej. 1A - DAM - 2026',
                            prefixIcon: const Icon(Icons.group_outlined),
                            errorText: _grupoError,
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _entrar,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Entrar en la porra'),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward, size: 20),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
