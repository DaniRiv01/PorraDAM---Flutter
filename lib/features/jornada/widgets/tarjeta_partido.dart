import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/escudo_equipo.dart';
import '../models/partido.dart';
import '../models/pronostico.dart';
import '../providers/pronosticos_provider.dart';

/// Tarjeta de un partido con dos casillas para escribir el pronóstico.
/// El texto que se está escribiendo vive en los controllers (estado efímero);
/// cuando las dos casillas tienen un número, se guarda en pronosticosProvider.
class TarjetaPartido extends ConsumerStatefulWidget {
  const TarjetaPartido({super.key, required this.partido});

  final Partido partido;

  @override
  ConsumerState<TarjetaPartido> createState() => _TarjetaPartidoState();
}

class _TarjetaPartidoState extends ConsumerState<TarjetaPartido> {
  final _local = TextEditingController();
  final _visitante = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Si ya había un pronóstico guardado (al volver a la pestaña), lo mostramos.
    final p = ref.read(pronosticosProvider)[widget.partido.id];
    if (p != null) {
      _local.text = '${p.local}';
      _visitante.text = '${p.visitante}';
    }
  }

  @override
  void dispose() {
    _local.dispose();
    _visitante.dispose();
    super.dispose();
  }

  void _alCambiar(String _) {
    final local = int.tryParse(_local.text);
    final visitante = int.tryParse(_visitante.text);
    final notifier = ref.read(pronosticosProvider.notifier);
    if (local != null && visitante != null) {
      notifier.guardar(Pronostico(
        partidoId: widget.partido.id,
        local: local,
        visitante: visitante,
      ));
    } else {
      notifier.borrar(widget.partido.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _fila(widget.partido.local, _local),
            const SizedBox(height: 8),
            _fila(widget.partido.visitante, _visitante),
          ],
        ),
      ),
    );
  }

  Widget _fila(String equipo, TextEditingController controller) {
    return Row(
      children: [
        EscudoEquipo(equipo: equipo),
        const SizedBox(width: 12),
        Expanded(child: Text(equipo)),
        SizedBox(
          width: 56,
          child: TextField(
            controller: controller,
            onChanged: _alCambiar,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 2,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              hintText: '-',
              counterText: '',
              isDense: true,
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ],
    );
  }
}
