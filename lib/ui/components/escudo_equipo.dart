import 'package:flutter/material.dart';
import '../../domain/models/equipo.dart';

class EscudoEquipo extends StatelessWidget {
  final Equipo equipo;
  final double size;

  const EscudoEquipo({super.key, required this.equipo, this.size = 48.0});

  @override
  Widget build(BuildContext context) {
    if (equipo.assetImage != null) {
      return Image.asset(
        equipo.assetImage!,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => _buildFallback(),
      );
    }

    return _buildFallback();
  }

  Widget _buildFallback() {
    final bgColor = Color(equipo.colorHex);
    final isLight = bgColor.computeLuminance() > 0.5;
    final textColor = isLight ? Colors.black : Colors.white;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey, width: 1.0),
      ),
      alignment: Alignment.center,
      child: Text(
        equipo.siglas,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: size * 0.25,
        ),
      ),
    );
  }
}
