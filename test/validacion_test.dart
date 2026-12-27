import 'package:flutter_test/flutter_test.dart';
import 'package:yachay_preu/features/acceso/dominio/validacion.dart';

void main() {
  test('Correo con espacios externos y alias de dirección', () {
    expect(Validacion.correo('  prueba+uno@ejemplo.edu.pe  '), isNull);
    for (final correo in [
      'a@',
      'a@b',
      '@b.pe',
      'a b@ejemplo.com',
      'a@b..pe',
      'a@@b.pe',
      'a@-b.pe',
    ]) {
      expect(
        Validacion.correo(correo),
        ErrorAcceso.correoInvalido,
        reason: correo,
      );
    }
  });
  test('Registro exige ocho caracteres y comparación exacta', () {
    expect(Validacion.nuevaClave('1234567'), ErrorAcceso.claveCorta);
    expect(Validacion.nuevaClave('12345678'), isNull);
    expect(
      Validacion.confirmar('abcd1234 ', 'abcd1234'),
      ErrorAcceso.diferentes,
    );
    expect(Validacion.confirmar('abcd1234', 'abcd1234'), isNull);
  });
  test('El consentimiento requiere aceptación explícita', () {
    for (final respuesta in [null, false]) {
      expect(Validacion.consentimiento(respuesta), ErrorAcceso.faltaAceptacion);
    }
    expect(Validacion.consentimiento(true), isNull);
  });
}
