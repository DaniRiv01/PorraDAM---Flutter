import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/tema.dart';
import '../../../core/escudos.dart';
import '../providers/alias_provider.dart';

/// Bienvenida: está fuera de la ShellRoute, por eso tiene su propio Scaffold.
class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  final _formKey = GlobalKey<FormState>();
  String _alias = '';

  void _enviar() {
    final form = _formKey.currentState!;
    if (!form.validate()) return; // 1. ¿es válido?
    form.save(); // 2. ejecuta onSaved y rellena _alias
    ref.read(aliasProvider.notifier).cambiar(_alias); // 3. lo guarda en el provider
    context.go('/jornada'); // 4. entra en la app
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(fondoPantalla, fit: BoxFit.cover),
          Container(color: Colors.black45), // oscurece el fondo
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text.rich(
                    TextSpan(
                      style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900),
                      children: [
                        TextSpan(text: 'Porra ', style: TextStyle(color: Colors.white)),
                        TextSpan(text: 'DAM', style: TextStyle(color: menta)),
                      ],
                    ),
                  ),
                  const Text(
                    'Pronostica los partidos y compite con tu clase.',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Tu alias',
                                prefixIcon: Icon(Icons.person_outline),
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) {
                                final texto = (v ?? '').trim();
                                if (texto.isEmpty) return 'Escribe tu alias';
                                if (texto.length < 3) return 'Mínimo 3 caracteres';
                                return null;
                              },
                              onSaved: (v) => _alias = v!.trim(),
                              onFieldSubmitted: (_) => _enviar(),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  padding: const EdgeInsets.all(16),
                                ),
                                onPressed: _enviar,
                                child: const Text('Entrar en la porra'),
                              ),
                            ),
                          ],
                        ),
                      ),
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
