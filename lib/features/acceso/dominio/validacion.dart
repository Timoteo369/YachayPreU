enum ErrorAcceso {
  obligatorio,
  correoInvalido,
  claveCorta,
  diferentes,
  faltaAceptacion,
}

abstract final class Validacion {
  static ErrorAcceso? requerido(String? valor) =>
      valor == null || valor.trim().isEmpty ? ErrorAcceso.obligatorio : null;

  static ErrorAcceso? correo(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return ErrorAcceso.obligatorio;
    final partes = texto.split('@');
    if (partes.length != 2 ||
        texto.contains(RegExp(r'\s')) ||
        partes.first.isEmpty ||
        partes.first.startsWith('.') ||
        partes.first.endsWith('.') ||
        partes.first.contains('..')) {
      return ErrorAcceso.correoInvalido;
    }
    final dominio = partes.last.split('.');
    if (dominio.length < 2 ||
        dominio.any(
          (parte) =>
              !RegExp(r'^[a-zA-Z0-9-]+$').hasMatch(parte) ||
              parte.startsWith('-') ||
              parte.endsWith('-'),
        )) {
      return ErrorAcceso.correoInvalido;
    }
    return null;
  }

  static ErrorAcceso? nuevaClave(String? valor) {
    if (requerido(valor) != null) return ErrorAcceso.obligatorio;
    return valor!.runes.length < 8 ? ErrorAcceso.claveCorta : null;
  }

  static ErrorAcceso? confirmar(String? valor, String clave) =>
      requerido(valor) ?? (valor == clave ? null : ErrorAcceso.diferentes);

  static ErrorAcceso? consentimiento(bool? aceptado) =>
      aceptado == true ? null : ErrorAcceso.faltaAceptacion;
}
