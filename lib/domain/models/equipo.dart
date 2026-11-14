class Equipo {
  final String id;
  final String nombre;
  final String siglas;
  final int colorHex;
  final String? assetImage;

  Equipo({
    required this.id,
    required this.nombre,
    required this.siglas,
    required this.colorHex,
    this.assetImage,
  });
}
