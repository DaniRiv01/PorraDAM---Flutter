class ValidarPerfil {
  static const int maxAlias = 15;

  static bool validarAlias(String alias) {
    if (alias.length < 2 || alias.length > maxAlias) return false;
    if (alias.trim().isEmpty) return false;
    return true;
  }

  static String normalizarGrupo(String grupo) {
    return grupo.trim().toUpperCase();
  }

  static bool validarGrupo(String grupo) {
    final normalizado = normalizarGrupo(grupo);
    final regex = RegExp(r'^[A-Z]{2,5}-\d{4}$');
    return regex.hasMatch(normalizado);
  }
}
